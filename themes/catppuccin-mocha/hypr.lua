-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 1,

        col = {
            -- Mauve -> Lavender -> Blue (Catppuccin Mocha)
            active_border   = { colors = { "rgba(cba6f7ff)", "rgba(b4befeff)", "rgba(89b4faff)" }, angle = 45 },
            -- Surface1
            inactive_border = "rgba(45475aff)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        --layout = toggle_layout,
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            -- Crust con opacidad ee (0xee11111b)
            color        = 0xee11111b,
        },

        blur = {
            enabled         = true,
            size            = 5,
            passes          = 4,
            ignore_opacity  = false,
            xray            = false,
        },
    },

    animations = {
        enabled = true,
    },
})
