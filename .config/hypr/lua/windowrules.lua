----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({
    name  = "windowrule-1",
    match = { title = "(Alacritty)$" },

    float  = true,
    center = true,
    size   = { "(monitor_w*0.65)", "(monitor_h*0.7)" },
})

hl.window_rule({
    name  = "windowrule-2",
    match = { title = "(yazi)$" },

    tile = true,
})

hl.window_rule({
    name  = "windowrule-3",
    match = { title = "(CopyQ)" },

    float = true,
})

hl.window_rule({
    name  = "windowrule-4",
    match = { title = "(Volume Control)" },

    float = true,
    size  = { "(monitor_w*0.3)", "(monitor_h*0.6)" },
})

hl.window_rule({
    name  = "windowrule-5",
    match = { title = "(Notejot)" },

    float  = true,
    center = true,
    size   = { "(monitor_w*0.5)", "(monitor_h*0.7)" },
})

hl.window_rule({
    name  = "windowrule-6",
    match = { title = "(Folio)" },

    float  = true,
    center = true,
    size   = { "(monitor_w*0.5)", "(monitor_h*0.7)" },
})

-- hl.window_rule({ name = "protonvpn", match = { title = "(Proton VPN)" }, float = true, center = true, size = { "50%", "30%" } })

hl.window_rule({
    name  = "windowrule-7",
    match = { title = "(Pulse Secure)" },

    float  = true,
    center = true,
    size   = { "(monitor_w*0.3)", "(monitor_h*0.5)" },
})

hl.window_rule({
    name  = "windowrule-8",
    match = { title = "(Waypaper)" },

    float  = true,
    center = true,
    size   = { "(monitor_w*0.5)", "(monitor_h*0.6)" },
})

hl.window_rule({
    name  = "windowrule-9",
    match = { title = "(Pomodorolm)" },

    float  = true,
    center = true,
    size   = { "(monitor_w*0.125)", "(monitor_h*0.3)" },
})

hl.window_rule({
    name  = "windowrule-10",
    match = { title = "(Todoist)" },

    float  = true,
    center = true,
    size   = { "(monitor_w*0.5)", "(monitor_h*0.7)" },
})


-- Special workspace

hl.window_rule({
    name  = "special-opacity",
    match = { workspace = "special:magic" },

    opacity = "0.5 0.5",
    no_blur = true,
})
