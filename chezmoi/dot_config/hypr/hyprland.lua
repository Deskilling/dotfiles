require("animations")
require("binds")
require("input")
require("permissions")
require("start")
require("windowrules")

require("colors")

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 10,

        border_size      = 2,

        resize_on_border = false,

        -- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/
        allow_tearing    = true,

        layout           = "dwindle"
    },

    decoration = {
        rounding         = 6,
        rounding_power   = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        blur             = {
            enabled  = true,
            variant  = "kawase",
            size     = 4,
            passes   = 2,
            vibrancy = 0.2,
            popups   = true
        },

        shadow           = {
            enabled = true,
            range        = 20,
            render_power = 3
        },

        motion_blur      = {
            enabled = true
        }
    },

    misc = {
        focus_on_activate = true,
        vrr               = 0
    },

    render = {
        direct_scanout = 1
    },

    animations = {
        enabled = true
    }
})
