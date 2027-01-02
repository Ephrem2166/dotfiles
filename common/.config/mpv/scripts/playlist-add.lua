local utils = require "mp.utils"

local media, patterns = {}, {}
for ext in ("mp4 mkv webm avi mov flv wmv m4v mpg mpeg ts m2ts ogv 3gp "
    .. "mp3 flac wav ogg opus m4a aac wma m3u m3u8"):gmatch("%S+") do
    -- playlist files can be picked, but are skipped when scanning folders
    media[ext] = not ext:find("^m3u")
    table.insert(patterns, "*." .. ext)
    table.insert(patterns, "*." .. ext:upper())
end
local filter = table.concat(patterns, " ")

local history = {} -- one set of playlist entry ids per add, for undo
local busy = false
local state_file = mp.command_native({"expand-path", "~~/playlist-add-lastdir"})

local function is_url(s) return s:match("^%a[%w+.-]+://") ~= nil end

local function normalize(path)
    if is_url(path) then return path end
    path = utils.join_path(mp.get_property("working-directory"), path)
    path = path:gsub("/%./", "/"):gsub("//+", "/")
    return (path:gsub("(.)/$", "%1"))
end

local function natural_key(s)
    return (s:lower():gsub("%d+", function(n) return string.rep("0", 20 - #n) .. n end))
end

local function scan(dir, out, depth)
    for _, name in ipairs(utils.readdir(dir, "files") or {}) do
        local ext = name:match("%.([^.]+)$")
        if name:sub(1, 1) ~= "." and ext and media[ext:lower()] then
            table.insert(out, utils.join_path(dir, name))
        end
    end
    if depth >= 8 then return end -- guards against symlink loops
    for _, name in ipairs(utils.readdir(dir, "dirs") or {}) do
        if name:sub(1, 1) ~= "." then scan(utils.join_path(dir, name), out, depth + 1) end
    end
end

local function add(paths)
    local items = {}
    for _, path in ipairs(paths) do
        local info = not is_url(path) and utils.file_info(path)
        if info and info.is_dir then scan(path, items, 0) else table.insert(items, path) end
    end
    table.sort(items, function(a, b) return natural_key(a) < natural_key(b) end)

    local seen = {}
    for _, entry in ipairs(mp.get_property_native("playlist")) do
        seen[normalize(entry.filename)] = true
    end

    local batch, added, skipped = {}, 0, 0
    for _, item in ipairs(items) do
        local key = normalize(item)
        if seen[key] then
            skipped = skipped + 1
        else
            seen[key] = true
            mp.commandv("loadfile", key, "append-play")
            local last = mp.get_property_number("playlist-count") - 1
            batch[mp.get_property_number("playlist/" .. last .. "/id")] = true
            added = added + 1
        end
    end
    if added > 0 then table.insert(history, batch) end
    mp.osd_message(string.format("Added %d, skipped %d duplicate(s)", added, skipped))
end

local function undo()
    local batch = table.remove(history)
    if not batch then mp.osd_message("Nothing to undo") return end
    local list, removed = mp.get_property_native("playlist"), 0
    for i = #list, 1, -1 do
        if batch[list[i].id] then
            mp.commandv("playlist-remove", i - 1)
            removed = removed + 1
        end
    end
    mp.osd_message("Removed " .. removed .. " item(s)")
end

local function lines(text)
    local out = {}
    for line in text:gmatch("[^\r\n]+") do table.insert(out, line) end
    return out
end

-- runs a command without blocking; calls on_missing if it is not installed
local function run(args, done, on_missing)
    mp.command_native_async({name = "subprocess", args = args, playback_only = false, capture_stdout = true},
        function(ok, result)
            if not ok or result.error_string == "init" then return on_missing() end
            done(result.status == 0 and result.stdout or nil)
        end)
end

local function last_dir()
    local f = io.open(state_file)
    local dir = f and f:read("*l")
    if f then f:close() end
    local info = dir and utils.file_info(dir)
    return info and info.is_dir and dir or os.getenv("HOME")
end

local function remember(path)
    local f = io.open(state_file, "w")
    if f then f:write((utils.split_path(path))) f:close() end
end

local function kdialog_args(folders)
    if folders then return {"kdialog", "--getexistingdirectory", last_dir()} end
    return {"kdialog", "--getopenfilename", last_dir(), "Media files (" .. filter .. ")",
        "--multiple", "--separate-output"}
end

local function zenity_args(folders)
    local args = {"zenity", "--file-selection", "--multiple", "--separator=\n",
        "--filename=" .. last_dir():gsub("/?$", "/")}
    table.insert(args, folders and "--directory" or ("--file-filter=Media files | " .. filter))
    return args
end

local function pick(folders)
    if busy then mp.osd_message("A dialog is already open") return end
    busy = true
    local first, second = zenity_args, kdialog_args
    if (os.getenv("XDG_CURRENT_DESKTOP") or ""):find("KDE") then
        first, second = kdialog_args, zenity_args
    end
    local function done(text)
        busy = false
        if not text then return end -- cancelled
        local paths = lines(text)
        if paths[1] then remember(paths[1]) add(paths) end
    end
    run(first(folders), done, function()
        run(second(folders), done, function()
            busy = false
            mp.osd_message("Install kdialog or zenity", 4)
        end)
    end)
end

-- returns a usable URL or existing path, or nil for anything else
local function clean(line)
    line = line:match("^%s*(.-)%s*$")
    line = line:match('^"(.*)"$') or line:match("^'(.*)'$") or line
    if line:find("^file://") then
        line = line:gsub("^file://", ""):gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)
    elseif is_url(line) then
        return not line:find("%s") and line or nil
    end
    line = line:gsub("^~/", function() return os.getenv("HOME") .. "/" end)
    if line ~= "" and utils.file_info(normalize(line)) then return normalize(line) end
end

local function paste()
    local args = os.getenv("WAYLAND_DISPLAY")
        and {"wl-paste", "--no-newline"}
        or {"xclip", "-selection", "clipboard", "-o"}
    run(args, function(text)
        local paths = {}
        for _, line in ipairs(lines(text or "")) do
            local path = clean(line)
            if path then table.insert(paths, path) end
        end
        if paths[1] then add(paths) else mp.osd_message("No link or existing path in clipboard") end
    end, function() mp.osd_message("Could not run " .. args[1], 4) end)
end

mp.add_key_binding("Ctrl+f", "add-files", function() pick(false) end)
mp.add_key_binding("Ctrl+d", "add-folders", function() pick(true) end)
mp.add_key_binding("Ctrl+v", "add-clipboard", paste)
mp.add_key_binding("Ctrl+z", "undo-add", undo)
