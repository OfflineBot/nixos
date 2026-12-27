-- Monitor profile per machine, picked by hostname (/etc/hostname, written by
-- NixOS from networking.hostName). Each machine only knows its own monitors.
--
-- The order matters: it decides the workspace block (1st monitor 1-10,
-- 2nd 11-20, ...) and the Alt+1/2/3 binds.
-- A new machine gets its own entry, keyed by its networking.hostName.

local function hostname()
    local f = io.open("/etc/hostname")
    if not f then return "" end
    local h = f:read("*l") or ""
    f:close()
    return h
end

local profiles = {
    pc = {
        { output = "DP-2", mode = "1920x1080@144.001", position = "0x180"    },
        { output = "DP-1", mode = "2560x1440@180.002", position = "1920x0"   },
        { output = "DP-3", mode = "1280x1024@75.025",  position = "4480x300" },
    },
    laptop = {
        { output = "eDP-1",    mode = "preferred", position = "0x0"  },
        { output = "HDMI-A-1", mode = "preferred", position = "auto" },
    },
}

return profiles[hostname()] or {}
