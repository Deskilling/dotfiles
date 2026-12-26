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
        gaps_in          = 4,
        gaps_out         = 12,

        border_size      = 2,

        resize_on_border = false,

        -- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/
        allow_tearing    = true,

        layout           = "dwindle"
    },

    decoration = {
        rounding         = 10,
        rounding_power   = 2,

        active_opacity   = 1.0,
        inactive_opacity = 0.7,

        dim_inactive     = false,
        dim_strength     = 0.25,

        blur             = {
            enabled  = true,
            variant  = "kawase",
            size     = 3,
            passes   = 2,
            noise    = 0.01,
            contrast = 0.95,
            brightness = 0.4,
            vibrancy = 0.25,
            vibrancy_darkness = 0.1,
            popups   = true
        },

        shadow           = {
            enabled = true,
            range        = 24,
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
