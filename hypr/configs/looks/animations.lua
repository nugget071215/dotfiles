hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("bookOpen", { type = "bezier", points = { {0.2, 0.9}, {0.2, 1.0} } })
hl.curve("stretch", { type = "bezier", points = { {0.3, 1.3}, {0.6, 1.0} } })

hl.animation({ leaf = "windows",    enabled = true, speed = 5, bezier = "stretch", style = "gnomed" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 5, bezier = "stretch", style = "gnomed" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "stretch", style = "gnomed" })
hl.animation({ leaf = "fade",       enabled = true, speed = 5, bezier = "bookOpen" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "bookOpen" })
