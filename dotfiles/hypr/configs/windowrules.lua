local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "vscode",
    match = {
        class = "code"
    },
    scrolling_width = 0.667,
})

hl.window_rule({
    name = "vscode",
    match = {
        class = "code"
    },
    scrolling_width = 0.667,
})

hl.window_rule({
    name = "godot",
    match = {
        class = "Godot"
    },
    scrolling_width = 1.0,
})

hl.window_rule({
    name = "kitty",
    match = {
        class = "kitty"
    },
    scrolling_width = 0.333,
})

hl.window_rule({
    name = "thunar",
    match = {
        class = "thunar"
    },
    scrolling_width = 0.333,
})

hl.window_rule({
    name = "blueman",
    match = {
        class = "blueman-manager"
    },
    float = true,
    size = {"monitor_w * 0.5", "monitor_h * 0.5"},
    pin = true,
})

hl.window_rule({
    name = "pavucontrol",
    match = {
        class = "org.pulseaudio.pavucontrol"
    },
    float = true,
    size = {"monitor_w * 0.5", "monitor_h * 0.5"},
    pin = true,
})