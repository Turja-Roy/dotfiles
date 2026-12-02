--------------------
---- MONITORS ----
--------------------

-- Mirror layout: external display mirrors laptop screen.
-- Only the primary (eDP-1) needs hl.monitor; the mirror target references it
-- via the `mirror` field. Declaring both with hl.monitor breaks mirroring.

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60.00",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output = "HDMI-A-1",
    mode   = "preferred",
    mirror = "eDP-1",
})


----------------------
---- WORKSPACES ----
----------------------

-- With mirroring, both displays share one desktop, so all workspaces live on
-- the primary (eDP-1). Fall back to eDP-1 if HDMI is unplugged (already the
-- primary, but kept for symmetry with monitor.lua).

for i = 1, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1", persistent = true })
end

local function on_hotplug(m)
    if m.name == "HDMI-A-1" then
        hl.exec_cmd("hyprctl reload")
    end
end

hl.on("monitor.added", on_hotplug)
hl.on("monitor.removed", on_hotplug)
