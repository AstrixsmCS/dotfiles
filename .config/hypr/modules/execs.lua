-- Autostart -- #

hl.on("hyprland.start", function()
    -- Start xdg-desktop-portals
    hl.exec_cmd("~/.config/hypr/scripts/xdg.sh")

    -- Privilege escalation
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- Load Wallpaper Daemon
    hl.exec_cmd("awww-daemon")

    -- Auto-mount removable storage
    hl.exec_cmd("udiskie")
    
    -- Idling
    hl.exec_cmd("hypridle")
    
    -- Load Notification center
    hl.exec_cmd("swaync")
    
    -- Load Hyprland plugins
    hl.exec_cmd("hyprpm reload -n")
    
    -- Keep clipboard contents after application close
    hl.exec_cmd("wl-clip-persist --clipboard regular")
    
    -- Store text and images in clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    
    -- Load Waybar
    hl.exec_cmd("~/.config/waybar/scripts/launch.sh")
    
    -- Cursor
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
end)

