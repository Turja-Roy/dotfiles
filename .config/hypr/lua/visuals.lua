----------------------
---- LOOK AND FEEL ----
----------------------

hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = { top = 3, right = 10, bottom = 10, left = 10 },

        border_size = 2,

        col = {
            active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = true,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 10,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- dim_inactive = true
        -- dim_strength = 0.2

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled  = true,
            size     = 7,
            passes   = 1,

            vibrancy = 0.1696,
        },
    },
})


hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "global",      enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "windows",     enabled = true, speed = 7,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 7,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",      enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8,  bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 6,  bezier = "default" })


hl.config({
    dwindle = {
        preserve_split = true,
        force_split    = 2,
    },
})


hl.config({
    master = {
        new_status = "master",
    },
})


hl.config({
    misc = {
        force_default_wallpaper    = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo      = true, -- If true disables the random hyprland logo / anime girl background. :(
        on_focus_under_fullscreen  = 1,
        exit_window_retains_fullscreen = true,
    },
})
