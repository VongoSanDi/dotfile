vim.pack.add({
	{
		src = 'https://github.com/mrcjkb/rustaceanvim',
		-- To avoid being surprised by breaking changes,
		-- I recommend you set a version range
		version = vim.version.range('^9'),
	},
})

local diagnostics = 'rust-analyzer'

vim.g.rustaceanvim = {
	server = {
		on_attach = function(_, bufnr)
			vim.keymap.set('n', 'gra', function()
				vim.cmd.RustLsp('codeAction')
			end, { desc = 'Code Action', buffer = bufnr })

			vim.keymap.set('n', '<leader>dr', function()
				vim.cmd.RustLsp('debuggables')
			end, { desc = 'Rust Debuggables', buffer = bufnr })
		end,
		default_settings = {
			['rust-analyzer'] = {
				cargo = {
					allFeatures = true,
					loadOutDirsFromCheck = true,
					buildScripts = {
						enable = true,
					},
				},
				checkOnSave = diagnostics == 'rust-analyzer',
				diagnostics = {
					enable = diagnostics == 'rust-analyzer',
				},
				procMacro = {
					enable = true,
				},
				files = {
					exclude = {
						'.direnv',
						'.git',
						'.jj',
						'.github',
						'.gitlab',
						'bin',
						'node_modules',
						'target',
						'venv',
						'.venv',
					},
					watcher = 'client',
				},
			},
		},
	},
}
