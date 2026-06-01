hl.config({
	decoration = {
		blur = {
			enabled = true,
			size = 4, -- Distance of the blur
			passes = 3, -- Amount of passes to perform (higher = more blur, heavier on GPU)
			new_optimizations = true, -- Recommended for better performance
			xray = true, -- If enabled, floating windows will ignore tiled windows in blur
			vibrancy = 0.1696, -- Saturation/vibrancy boost
		},
	},
})
