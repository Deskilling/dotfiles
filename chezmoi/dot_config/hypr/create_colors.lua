local primary   = "rgb(cba6f7)"
local surface   = "rgb(313244)"
local secondary = "rgb(b4befe)"
local error     = "rgb(f38ba8)"

hl.config({
    general = {
        col = {
            active_border = { colors = { primary, secondary }, angle = 45 },
            inactive_border = surface,
        },
    },

    group = {
        col = {
            border_active = secondary,
            border_inactive = surface,
            border_locked_active = error,
            border_locked_inactive = surface,
        },

        groupbar = {
            col = {
                active = secondary,
                inactive = surface,
                locked_active = error,
                locked_inactive = surface,
            },
        },
    },
})
