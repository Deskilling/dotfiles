hl.window_rule({
    name = "vscodium-transparent",
    match = { class = "^codium$" },
    opacity = "0.8 0.7",
    no_blur = false,
})

hl.window_rule({ name = "fullscreen", match = { fullscreen = true }, immediate = true })
