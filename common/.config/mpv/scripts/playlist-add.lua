local function run(args, on_output, on_missing)
    mp.command_native_async({name = "subprocess", args = args, playback_only = false, capture_stdout = true},
        function(ok, result)
            if ok and result.status == 0 then
                on_output(result.stdout)
            elseif not ok or result.error_string == "init" then
                if on_missing then return on_missing() end
                mp.osd_message("Could not run " .. args[1] .. " (is it installed?)", 4)
            end
        end)
end

-- adds one playlist entry per non-empty line
local function add(text)
    local count = 0
    for line in text:gmatch("[^\r\n]+") do
        mp.commandv("loadfile", line, "append-play")
        count = count + 1
    end
    mp.osd_message(count > 0 and ("Added " .. count .. " item(s)") or "Nothing to add")
end

local extensions = "mp4 mkv webm avi mov flv wmv m4v mpg mpeg ts m2ts ogv 3gp "
    .. "mp3 flac wav ogg opus m4a aac wma m3u m3u8"

local function media_patterns()
    local patterns = {}
    for ext in extensions:gmatch("%S+") do
        table.insert(patterns, "*." .. ext)
        table.insert(patterns, "*." .. ext:upper())
    end
    return table.concat(patterns, " ")
end

local function kdialog_args(folders)
    local home = os.getenv("HOME")
    if folders then
        return {"kdialog", "--getexistingdirectory", home}
    end
    return {"kdialog", "--getopenfilename", home, "Media files (" .. media_patterns() .. ")",
        "--multiple", "--separate-output"}
end

local function zenity_args(folders)
    local args = {"zenity", "--file-selection", "--multiple", "--separator=\n"}
    table.insert(args, folders and "--directory" or ("--file-filter=Media files | " .. media_patterns()))
    return args
end

local function pick(folders)
    local first, second = zenity_args, kdialog_args
    if (os.getenv("XDG_CURRENT_DESKTOP") or ""):find("KDE") then
        first, second = kdialog_args, zenity_args
    end
    run(first(folders), add, function() run(second(folders), add) end)
end

local function paste()
    local args = os.getenv("WAYLAND_DISPLAY")
        and {"wl-paste", "--no-newline"}
        or {"xclip", "-selection", "clipboard", "-o"}
    run(args, add)
end

mp.add_key_binding("Ctrl+f", "add-files", function() pick(false) end)
mp.add_key_binding("Ctrl+d", "add-folders", function() pick(true) end)
mp.add_key_binding("Ctrl+v", "add-clipboard", paste)
