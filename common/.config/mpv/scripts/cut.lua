local utils = require "mp.utils"
local start_time = nil

mp.register_event("start-file", function() start_time = nil end)

local function cut(precise)
    local now = mp.get_property_number("time-pos")
    if not now then return end

    if not start_time then
        start_time = now
        mp.osd_message(string.format("Start: %.2f s (press again at the end)", now))
        return
    end

    local a, b = math.min(start_time, now), math.max(start_time, now)
    start_time = nil
    if b - a < 0.1 then mp.osd_message("Clip too short") return end

    local input = utils.join_path(mp.get_property("working-directory"), mp.get_property("path"))
    local base, ext = input:match("^(.*)(%.[^%./\\]+)$")
    if not base then mp.osd_message("Only works with local files") return end
    local home = os.getenv("HOME") or os.getenv("USERPROFILE")
    local videos = utils.join_path(home, "Videos")
    local name = mp.get_property("filename/no-ext")
    local output = string.format("%s_cut_%d-%d%s", utils.join_path(videos, name), math.floor(a), math.floor(b), precise and ".mp4" or ext)

    local args = {"ffmpeg", "-n", "-v", "error", "-ss", tostring(a), "-i", input, "-t", tostring(b - a)}
    local codec = precise
        and {"-map", "0:v:0", "-map", "0:a?", "-c:v", "libx264", "-crf", "18", "-c:a", "aac"}
        or {"-map", "0", "-c", "copy"}
    for _, v in ipairs(codec) do table.insert(args, v) end
    table.insert(args, output)

    mp.osd_message("Cutting...")
    mp.command_native_async({name = "subprocess", args = args, playback_only = false},
        function(ok, result)
            if ok and result.status == 0 then
                mp.osd_message("Saved: " .. output, 4)
            else
                mp.osd_message("Cut failed (check the console and that ffmpeg is installed)", 4)
            end
        end)
end

mp.add_key_binding("Alt+c", "cut-cancel", function()
    mp.osd_message(start_time and "Start point cleared" or "No start point set")
    start_time = nil
end)
mp.add_key_binding("c", "cut-fast", function() cut(false) end)
mp.add_key_binding("C", "cut-precise", function() cut(true) end)
