hl.layer_rule({
    name = "walker-anim",
    match = { namespace = "walker" },
    animation = "popin",
})

hl.window_rule({
    name = "zen-no-transparent",
    match = { class = "zen" },
    opacity = "1.0 override 1.0 override 1.0 override",
})

hl.window_rule({
	name = "float-all-opengl",
	match = {
		title = "AS-youcan-CII"
	},
	float = true
})
