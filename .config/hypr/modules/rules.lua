-- -- Window and layer rules -- #

-- -- Window rules
hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    -- Ignore maximize requests from all apps. You'll probably like this.
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    -- Fix some dragging issues with XWayland
    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name = "move-hyprland-run",
    match = {
        class = "hyprland-run",
    },
    move = "20 monitor_h-120",
    float = true,
})

-- nwg-look
hl.window_rule({
    name = "nwg-look",
    match = {
        class = "(nwg-look)",
    },
    float = true,
    center = true,
    size = "700 600",
})

-- Picture-in-Picture
hl.window_rule({
    name = "Picture-in-Picture",
    match = {
        title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$",
    },
    float = true,
    pin = true,
    center = true,
})

-- -- Layer rules

-- Blur Waybar
hl.layer_rule({
    match = { namespace = "waybar" },
    blur = true,
    ignore_alpha = 0.5,
    no_anim = true,
})

-- Blur swaync
hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "swaync-notification-window" },
    blur = true,
})

-- ignorezero -> ignore_alpha = 0
hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    ignore_alpha = 0,
})

hl.layer_rule({
    match = { namespace = "swaync-notification-window" },
    ignore_alpha = 0,
})

-- Blur wlogout
hl.layer_rule({
    match = { namespace = "logout_dialog" },
    blur = true,
    animation = "fade",
})

-- Rofi
hl.layer_rule({
    match = { namespace = "rofi" },
    animation = "popin 95%",
})

-- Hyprpicker
hl.layer_rule({
    match = { namespace = "hyprpicker" },
    animation = "fade",
})

