require("configs/colors")

hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,

        border_size = 2,

        col = {
            active_border   = blue,
            inactive_border = surface2,
        },

        resize_on_border = true,

        allow_tearing = false,

        layout = "scrolling",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = false,
            size      = 5,
            passes    = 3,
            vibrancy  = 0.1696,
            new_optimizations = true,
        },
    },

    animations = {
        enabled = true,
    },
})