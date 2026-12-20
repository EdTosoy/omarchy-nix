-- Productivity-focused Hyprland appearance.

hl.config({
    general = {
        layout = "dwindle",
        gaps_in = 0,
        gaps_out = 0,
        border_size = 2,
    },

    input = {
        follow_mouse = 1,
    },

    decoration = {
        rounding = 0,
    },

    animations = {
        enabled = true,
    },
})

-- Smooth, subtle workspace transitions.
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint",
    style = "slide",
})
