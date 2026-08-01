-- Adds git related signs to the gutter, as well as utilities for managing changes
-- NOTE: gitsigns is already included in init.lua but contains only the base
-- config. This will add also the recommended keymaps.

vim.pack.add({ 'https://github.com/lewis6991/gitsigns.nvim' })

require('gitsigns').setup({
	signs = {
		add = { text = '+' }, ---@diagnostic disable-line: missing-fields
		change = { text = '~' }, ---@diagnostic disable-line: missing-fields
		delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
		topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
		changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
	},
	on_attach = function(bufnr)
		local gitsigns = require('gitsigns')

		local function map(mode, l, r, opts)
			opts = opts or {}
			opts.buffer = bufnr
			vim.keymap.set(mode, l, r, opts)
		end

		-- Navigation
		map('n', ']c', function()
			if vim.wo.diff then
				vim.cmd.normal({ ']c', bang = true })
			else
				gitsigns.nav_hunk('next')
			end
		end, { desc = 'Jump to next git [c]hange' })

		map('n', '[c', function()
			if vim.wo.diff then
				vim.cmd.normal({ '[c', bang = true })
			else
				gitsigns.nav_hunk('prev')
			end
		end, { desc = 'Jump to previous git [c]hange' })

		-- Actions
		-- visual mode
		map({ 'n', 'v' }, '<leader>g', '+Git')
		map('v', '<leader>gs', function()
			gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
		end, { desc = '[G]it [S]tage hunk' })
		map('v', '<leader>gr', function()
			gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
		end, { desc = '[G]it [R]eset hunk' })
		-- normal mode
		map('n', '<leader>gs', gitsigns.stage_hunk, { desc = '[G]it [S]tage hunk' })
		map('n', '<leader>gr', gitsigns.reset_hunk, { desc = '[G]it [R]eset hunk' })
		map('n', '<leader>gS', gitsigns.stage_buffer, { desc = '[G]it [S]tage buffer' })
		map('n', '<leader>gR', gitsigns.reset_buffer, { desc = '[G]it [R]eset buffer' })
		map('n', '<leader>gp', gitsigns.preview_hunk, { desc = '[G]it [P]review hunk' })
		map('n', '<leader>gi', gitsigns.preview_hunk_inline, { desc = '[G]it preview hunk [I]nline' })
		map('n', '<leader>gb', function()
			gitsigns.blame_line({ full = true })
		end, { desc = '[G]it [B]lame line' })
		map('n', '<leader>gd', gitsigns.diffthis, { desc = '[G]it [D]iff against index' })
		map('n', '<leader>gD', function()
			gitsigns.diffthis('@')
		end, { desc = '[G]it [D]iff against last commit' })
		map('n', '<leader>gQ', function()
			gitsigns.setqflist('all')
		end, { desc = '[G]it hunk [Q]uickfix list (all files in repo)' })
		map('n', '<leader>gq', gitsigns.setqflist, { desc = '[G]it hunk [Q]uickfix list (all changes in this file)' })

		-- Toggles
		map('n', '<leader>Tb', gitsigns.toggle_current_line_blame, { desc = '[T]oggle git show [b]lame line' })
		map('n', '<leader>Tw', gitsigns.toggle_word_diff, { desc = '[T]oggle git intra-line [w]ord diff' })

		-- Text object
		map({ 'o', 'x' }, 'ih', gitsigns.select_hunk)
	end,
})
