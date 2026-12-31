local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		-- Leader triggers
		{ mode = { "n", "x" }, keys = "<Leader>" },

		-- `[` and `]` keys
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },

		-- Built-in completion
		{ mode = "i", keys = "<C-x>" },

		-- `g` key
		{ mode = { "n", "x" }, keys = "g" },

		-- Marks
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },

		-- Registers
		{ mode = { "n", "x" }, keys = '"' },
		{ mode = { "i", "c" }, keys = "<C-r>" },

		-- Window commands
		{ mode = "n", keys = "<C-w>" },

		-- `z` key
		{ mode = { "n", "x" }, keys = "z" },
	},

	clues = {
		-- Enhance this by adding descriptions for <Leader> mapping groups
		{ mode = "n", keys = "<Leader>b", desc = "+Buffers" },
		{ mode = "n", keys = "<Leader>e", desc = "+Explore/Edit" },
		{ mode = "n", keys = "<Leader>f", desc = "+Find" },
		{ mode = "n", keys = "<Leader>g", desc = "+Git" },
		{ mode = "n", keys = "<Leader>l", desc = "+Language" },
		-- { mode = "n", keys = "<Leader>L", desc = "+Lua/Log" },
		-- { mode = "n", keys = "<Leader>r", desc = "+R" },
		{ mode = "n", keys = "<Leader>t", desc = "+Test" },
		{ mode = "n", keys = "<Leader>T", desc = "+Terminal" },
		--{ mode = "n", keys = "<Leader>u", desc = "+Options (toggle)" },
		--{ mode = "n", keys = "<Leader><Tab>", desc = "+Onglets" },

		{ mode = "x", keys = "<Leader>g", desc = "+Git" },
		{ mode = "x", keys = "<Leader>l", desc = "+Language" },

		miniclue.gen_clues.square_brackets(),
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},
	window = {
		delay = 300,
		config = { width = "auto" },
	},
})
