vim.pack.add({ 'https://github.com/nvim-neotest/neotest', 'https://github.com/nvim-neotest/nvim-nio', 'https://github.com/antoinemadec/FixCursorHold.nvim' })

require('neotest').setup({
	adapters = {
		require('rustaceanvim.neotest'),
	},
})
