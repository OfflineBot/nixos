-- accent colour shared with hyprland and quickshell via ~/.config/theme/accent
-- (first line, hex). picked up on startup; cycled live with Mod+Ctrl+X.
-- only colours the active scheme offers count, so a stale accent left over
-- from another scheme falls back to that scheme's default.
return function(allowed, default)
    local f = io.open(os.getenv("HOME") .. "/.config/theme/accent", "r")
    if not f then return default end
    local l = f:read("l")
    f:close()
    l = l and l:gsub("[^%x]", ""):lower()
    if not l or #l ~= 6 then return default end
    for _, hex in ipairs(allowed) do
        if hex:gsub("#", ""):lower() == l then return "#" .. l end
    end
    return default
end
