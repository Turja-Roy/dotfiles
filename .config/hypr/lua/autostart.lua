-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    -- Hide the NVIDIA dGPU from apps: probing it wakes it from sleep (~2.6 s per app open/close)
    hl.env("__EGL_VENDOR_LIBRARY_FILENAMES", "/usr/share/glvnd/egl_vendor.d/50_mesa.json")
    hl.env("VK_DRIVER_FILES", "/usr/share/vulkan/icd.d/radeon_icd.json")

    hl.exec_cmd("noctalia")
    -- hl.exec_cmd("swww-daemon")
    -- hl.exec_cmd("waybar")
    -- hl.exec_cmd("pamac-tray")
    hl.exec_cmd("nm-applet")
    -- hl.exec_cmd("swaync")
    hl.exec_cmd("hyprpm reload -n")

    hl.exec_cmd("copyq")
    hl.exec_cmd("fcitx5")

    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- hl.exec_cmd("hypridle")

    hl.exec_cmd(
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE" ..
        " && systemctl --user start hyprland-session.target")
    hl.exec_cmd("systemctl --user start xdg-desktop-portal-hyprland")

    -- hl.exec_cmd("/home/turja/.local/bin/vpnup -sp US")
    hl.exec_cmd("protonvpn-app --start-minimized")

    -- hl.exec_cmd("/home/turja/.local/bin/auto-idle-inhibit")
end)

hl.on("hyprland.shutdown", function()
    hl.exec_cmd("systemctl --user stop hyprland-session.target")
end)
