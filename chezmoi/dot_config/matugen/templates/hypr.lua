-- https://github.com/noctalia-dev/noctalia/blob/main/assets/templates/hyprland/hyprland.lua

local primary = "rgb({{colors.primary.default.hex_stripped}})"
local surface = "rgb({{colors.surface.default.hex_stripped}})"
local secondary = "rgb({{colors.secondary.default.hex_stripped}})"
local error = "rgb({{colors.error.default.hex_stripped}})"

hl.config({

    decoration = {
        shadow = {
            color = "rgba({{colors.primary.default.hex_stripped}}55)",
            color_inactive = "rgba({{colors.shadow.default.hex_stripped}}66)",
        },
    },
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
