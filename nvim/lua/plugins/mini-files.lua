--TODO: Passer à dir.lua lorsqu'il sera plus complet
require("mini.files").setup({
	mappings = {
		-- Reverse go_in & go_in_plus because 99% of the time I use "l" to go in
		go_in = "L",
		go_in_plus = "l",
		go_out = "H",
		go_out_plus = "h",
	},
	windows = {
		preview = true,
		width_preview = 50,
	},
})
