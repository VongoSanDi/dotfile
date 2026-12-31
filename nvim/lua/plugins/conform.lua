require("conform").setup({
	-- format_on_save = {
	-- 	timeout_ms = 500,
	-- 	lsp_format = "fallback",
	-- },
	-- Allow formatting from LSP server if no dedicated formatter is available
	default_format_opts = { lsp_format = "fallback" },
	formatters_by_ft = {
		["*"] = { "trim_whitespace", "trim_newlines" },
		bash = { "shfmt" },
		css = { "oxfmt" },
		html = { "oxfmt" },
		javascript = { "oxfmt" },
		javascriptreact = { "oxfmt" },
		json = { "oxfmt" },
		jsonc = { "oxfmt" },
		json5 = { "oxfmt" },
		lua = { "stylua" },
		markdown = { "oxfmt" },
		pug = { "oxfmt" },
		sass = { "oxfmt" },
		scss = { "oxfmt" },
		sh = { "shfmt" },
		typescript = { "oxfmt" },
		typescriptreact = { "oxfmt" },
		vue = { "oxfmt" },
	},
})
