-- ---------------------------------------------------------------------------
-- lsp
-- ---------------------------------------------------------------------------
vim.lsp.enable({
	"lua_ls",
	"nushell",
	"vue_ls",
	"vtsls",
})

vim.diagnostic.config({
	signs = {
		text = {
			-- [vim.diagnostic.severity.ERROR] = '✘',
			-- [vim.diagnostic.severity.WARN] = '▲',
			-- [vim.diagnostic.severity.HINT] = '⚑',
			-- [vim.diagnostic.severity.INFO] = '»',
		},
	},
	severity_sort = true,
	underline = true,
	update_in_insert = true,
	virtual_lines = {
		overflow = "auto",
		current_line = true,
		severity = { min = "ERROR", max = "ERROR" },
	},
	-- virtual_text = {
	-- 	current_line = true,
	-- 	severity = { min = "ERROR", max = "ERROR" },
	-- },
})

vim.lsp.codelens.enable(true)
vim.lsp.inlay_hint.enable(true)
