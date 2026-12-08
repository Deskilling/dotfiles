local mod = "CTRL + ALT + SUPER"

hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun"))

hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd("rio"))

hl.bind(mod .. " + E", hl.dsp.window.cycle_next())
hl.bind(mod .. " + Q", hl.dsp.window.cycle_next({ next = false }))

hl.bind(mod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))

hl.bind(mod .. " + J", hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + K", hl.dsp.window.move({ direction = "down" }))
hl.bind(mod .. " + I", hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + L", hl.dsp.window.move({ direction = "right" }))

hl.bind(mod .. " + X", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + G", hl.dsp.window.fullscreen())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind("ALT + F4", hl.dsp.window.close())

hl.bind("ALT + TAB", hl.dsp.window.cycle_next())
hl.bind("ALT + SHIFT + TAB", hl.dsp.window.cycle_next({ next = false }))

local ws_base = { ["DP-2"] = 0, ["DP-1"] = 10 }
local function ws(i)
    local m = hl.get_active_monitor()
    return i + (m and ws_base[m.name] or 0)
end

for i = 1, 9 do
    hl.bind(mod .. " + " .. i, function () hl.dispatch(hl.dsp.focus({ workspace = ws(i) })) end)
    hl.bind(mod .. " + SHIFT + " .. i, function () hl.dispatch(hl.dsp.window.move({ workspace = ws(i) })) end)
end

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("Print", hl.dsp.exec_cmd("sh -c 'grim -g \"$(slurp)\" - | wl-copy'"))

local lk = { locked = true }
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"), lk)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), lk)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), lk)
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), lk)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), lk)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), lk)
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), lk)

hl.bind("ALT + 1", hl.dsp.focus({ monitor = "DP-2" }))
hl.bind("ALT + 2", hl.dsp.focus({ monitor = "DP-1" }))
