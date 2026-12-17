local terminal    = "rio"
local fileManager = "nautilus"

hl.monitor({
    output   = "DP-2",
    mode     = "2560x1440@143.856",
    position = "0x0",
    scale    = 1,
})

hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@239.97000",
    position = "2560x0",
    scale    = 1,
    bitdepth = 10,
    cm       = "hdr",
    supports_wide_color = true,
    supports_hdr        = true,
    sdrbrightness       = 1.0,
    sdr_min_luminance   = 0.005,
    sdr_max_luminance   = 250,
    sdrsaturation       = 1.1,
})

for i = 1, 9 do
    hl.workspace_rule({ workspace = tostring(i),      monitor = "DP-2", persistent = true, default = (i == 1) })
    hl.workspace_rule({ workspace = tostring(i + 10), monitor = "DP-1", persistent = true, default = (i == 1) })
end

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
    hl.exec_cmd("quickshell")
end)

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")

hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")

hl.env("GTK_USE_PORTAL", "1")
hl.env("GDK_BACKEND", "wayland,x11,*")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")

hl.env("SDL_VIDEODRIVER", "wayland,x11")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("OZONE_PLATFORM", "wayland")
