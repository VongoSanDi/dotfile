require("mini.diff").setup({
	view = {
		view = {
			-- show whole reference part above whole buffer part, as in `git diff`
			overlay_style = "hunk",
		},
		style = "sign",
		signs = { add = "+", change = "~", delete = "-" },
		-- signs = { add = ' ', change = ' ', delete = '' },
	},
})
