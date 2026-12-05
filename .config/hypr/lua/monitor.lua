--------------------
---- MONITORS ----
--------------------

-- Vertical orientation
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@120.00",
    position = "0x0",
    scale    = "1",
    vrr      = 2,
})

hl.monitor({
    output   = "eDP-1",
    mode     = "2560x1600@165.00",
    position = "0x1080",
    scale    = "1.33",
})

-- Horizontal orientation
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@120.00", position = "0x0", scale = 1 })
-- hl.monitor({ output = "eDP-1", mode = "1920x1080@60.00", position = "1920x0", scale = 1 })

-- Mirror
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })


----------------------
---- WORKSPACES ----
----------------------

-- 1-5 live on HDMI-A-1. Hyprland ignores a persistent rule whose monitor is absent,
-- so fall back to eDP-1 when it's unplugged, and re-apply the rules on hotplug.
local external = hl.get_monitor("HDMI-A-1") and "HDMI-A-1" or "eDP-1"

for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), monitor = external, persistent = true })
end

for i = 6, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1", persistent = true })
end

local function on_hotplug(m)
    if m.name == "HDMI-A-1" then
        hl.exec_cmd("hyprctl reload")
    end
end

hl.on("monitor.added", on_hotplug)
hl.on("monitor.removed", on_hotplug)
