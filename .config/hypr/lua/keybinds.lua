---------------------
---- KEYBINDINGS ----
---------------------

local mainMod     = "SUPER"
local terminal    = Progs.terminal
local terminal2   = Progs.terminal2
local fileManager = Progs.fileManager
local menu        = Progs.menu
local dmenu       = Progs.dmenu

-- App bindings
hl.bind(mainMod .. " + RETURN",           hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + RETURN",   hl.dsp.exec_cmd(terminal .. " -e tmux"))
hl.bind(mainMod .. " + SPACE",            hl.dsp.exec_cmd(menu))
hl.bind("CTRL + ALT + T",                 hl.dsp.exec_cmd(terminal2))
hl.bind("SHIFT + CTRL + ALT + T",         hl.dsp.exec_cmd(terminal2 .. " -e tmux"))
hl.bind(mainMod .. " + E",                hl.dsp.exec_cmd(fileManager))
-- hl.bind(mainMod .. " + R",             hl.dsp.exec_cmd(terminal .. " -e ranger"))
-- hl.bind(mainMod .. " + SHIFT + R",     hl.dsp.exec_cmd(terminal2 .. " -e ranger"))
hl.bind(mainMod .. " + R",                hl.dsp.exec_cmd(terminal .. " -T yazi -e yazi"))
hl.bind(mainMod .. " + SHIFT + R",        hl.dsp.exec_cmd(terminal .. " -e yazi"))
hl.bind(mainMod .. " + T",                hl.dsp.exec_cmd(terminal .. " -e htop"))
hl.bind(mainMod .. " + SHIFT + T",        hl.dsp.exec_cmd(terminal2 .. " -e htop"))
hl.bind(mainMod .. " + F1",               hl.dsp.exec_cmd("zen-browser"))
hl.bind(mainMod .. " + SHIFT + F1",       hl.dsp.exec_cmd("brave --incognito"))
hl.bind(mainMod .. " + SHIFT + D",        hl.dsp.exec_cmd(dmenu))
hl.bind(mainMod .. " + SHIFT + E",        hl.dsp.exec_cmd("rofi -show emoji -modi emoji"))
hl.bind(mainMod .. " + SHIFT + X",        hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + V",                hl.dsp.exec_cmd("copyq toggle"))

-- Screenshot
local screenshots = "$HOME/Pictures/Screenshots"
local stamp       = "$(date +%Y-%m-%d-%H-%M-%S).png"

hl.bind(mainMod .. " + SHIFT + S",        hl.dsp.exec_cmd("hyprshot -m region --clipboard-only")) -- region, no freeze
hl.bind(mainMod .. " + CTRL + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region -z --clipboard-only")) -- region, freeze
-- hl.bind(mainMod .. " + PRINT",            hl.dsp.exec_cmd("hyprshot -m region -o " .. screenshots .. " -f " .. stamp))
hl.bind(mainMod .. " + PRINT",      hl.dsp.exec_cmd("hyprshot -m window -o " .. screenshots .. " -f " .. stamp))
hl.bind(mainMod .. " + CTRL + PRINT",      hl.dsp.exec_cmd("hyprshot -m active -m output -o " .. screenshots .. " -f " .. stamp))

-- Window behavior bindings
hl.bind(mainMod .. " + Q",                hl.dsp.window.close())
hl.bind(mainMod .. " + ESCAPE",           hl.dsp.exec_cmd("hyprctl kill"))
hl.bind(mainMod .. " + SHIFT + F",        hl.dsp.window.float())
hl.bind(mainMod .. " + F",                hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + F11",              hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + P",                hl.dsp.window.pseudo())
hl.bind(mainMod .. " + SHIFT + P",        hl.dsp.window.pin())
hl.bind(mainMod .. " + W",                hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + A",                hl.dsp.layout("swapsplit"))
hl.bind("ALT + TAB",                      hl.dsp.window.cycle_next())

-- Opacity presets
local function opacity(active, inactive)
    return function()
        hl.config({ decoration = { active_opacity = active, inactive_opacity = inactive } })
    end
end

hl.bind("CTRL + ALT + A", opacity(1.0, 0.4))
hl.bind("CTRL + ALT + O", opacity(0.9, 0.8))
hl.bind("CTRL + ALT + I", opacity(1.0, 1.0))

-- Monitor rotation bindings
local function rotate(output, transform)
    return function()
        hl.monitor({
            output    = output,
            mode      = "preferred",
            position  = "auto",
            scale     = 1,
            transform = transform,
        })
    end
end

hl.bind("CTRL + ALT + UP",                        rotate("eDP-1", 0))
hl.bind("CTRL + ALT + LEFT",                      rotate("eDP-1", 1))
hl.bind("CTRL + ALT + RIGHT",                     rotate("eDP-1", 3))
hl.bind("CTRL + ALT + DOWN",                      rotate("eDP-1", 2))

hl.bind(mainMod .. " + CTRL + ALT + UP",          rotate("HDMI-A-1", 0))
hl.bind(mainMod .. " + CTRL + ALT + LEFT",        rotate("HDMI-A-1", 1))
hl.bind(mainMod .. " + CTRL + ALT + RIGHT",       rotate("HDMI-A-1", 3))
hl.bind(mainMod .. " + CTRL + ALT + DOWN",        rotate("HDMI-A-1", 2))

-- Wallpaper bindings
-- hl.bind(mainMod .. " + ALT + n",       hl.dsp.exec_cmd("/home/turja/dotfiles/.config/hypr/scripts/change_wallpaper.sh next"))
-- hl.bind(mainMod .. " + ALT + p",       hl.dsp.exec_cmd("/home/turja/dotfiles/.config/hypr/scripts/change_wallpaper.sh prev"))
-- hl.bind(mainMod .. " + ALT + f",       hl.dsp.exec_cmd("variety -f"))
hl.bind(mainMod .. " + ALT + r",          hl.dsp.exec_cmd("waypaper --random"))
hl.bind(mainMod .. " + ALT + w",          hl.dsp.exec_cmd("waypaper"))

-- Move focus with mainMod + vim keys
hl.bind(mainMod .. " + H",                hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L",                hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",                hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",                hl.dsp.focus({ direction = "down" }))

-- Move windows with mainMod + SHIFT + vim keys
hl.bind(mainMod .. " + SHIFT + H",        hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L",        hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K",        hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J",        hl.dsp.window.move({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",                hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + CTRL + S",         hl.dsp.window.move({ workspace = "special:magic" }))
hl.workspace_rule({ workspace = "special:magic", gaps_out = 80 })

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down",       hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",         hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272",        hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",        hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),  { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
-- Toggle microphone mute and toggle the LED on the mic mute key
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(
    "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && " ..
    "if [ $(brightnessctl --device='platform::micmute' get) == 0 ]; " ..
    "then brightnessctl --device='platform::micmute' s 1; " ..
    "else brightnessctl --device='platform::micmute' s 0; fi"),                                 { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -d amdgpu_bl\\* s 5%+"),                        { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -d amdgpu_bl\\* s 5%-"),                        { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


-- Openbangla
hl.bind(mainMod .. " + F12", hl.dsp.exec_cmd("fcitx5-remote -t"))


-- Move all windows to another workspace with mainMod + CTRL + [0-9]
local function moveWindowsCurrentWorkspace(ws, f)
	local cws = hl.get_active_workspace()
	local windows = hl.get_windows({ workspace = cws })
	table.sort(windows, function(a, b)
		if a.at.y ~= b.at.y then
			return a.at.y < b.at.y
		end
		return a.at.x < b.at.x
	end)
	for _, w in ipairs(windows) do
		hl.dispatch( hl.dsp.window.move({ window = w, workspace = ws, follow = f }))
	end
end

for i = 1, 10 do
	hl.bind("SUPER+CTRL+" .. i%10, function()
		moveWindowsCurrentWorkspace(i, true)
	end)
	hl.bind("SUPER+CTRL+SHIFT+" .. i%10, function()
		moveWindowsCurrentWorkspace(i, false)
	end)
end
