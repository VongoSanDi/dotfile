local ai = require("mini.ai")

ai.setup({
	custom_textobjects = {
		-- aB / iB: the whole buffer
		--   ggdaB  -> delete everything
		--   yiB    -> copy the whole file
		B = MiniExtra.gen_ai_spec.buffer(),

		-- aF / iF: a function definition (not a call)
		--   vaF    -> select the whole function
		--   diF    -> delete the function body only
		F = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),

		-- ao / io: a code block (if, for, while...)
		--   dao    -> delete the whole block
		--   cio    -> change the content of the block
		o = ai.gen_spec.treesitter({ a = "@block.outer", i = "@block.inner" }),
	},

	-- Only match a textobject that surrounds the cursor.
	-- To target something else, ask explicitly:
	--   `an` / `in` = next one      (e.g. cinq" -> change the next "quotes")
	--   `al` / `il` = previous one  (e.g. dal)  -> delete the last (a)rgument)
	search_method = "cover",
})
