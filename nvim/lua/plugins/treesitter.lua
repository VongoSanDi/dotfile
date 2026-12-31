-- Languages to install and enable
-- https://github.com/nvim-treesitter/nvim-treesitter/blob/main/SUPPORTED_LANGUAGES.md
-- Can be checked with :lua print(#require('nvim-treesitter').get_installed() .. ' parsers installed')
local languages = {
	"bash",
	"c_sharp",
	"comment",
	"css",
	"diff",
	"gitcommit",
	"html",
	"javascript",
	"jsdoc",
	"json",
	"lua",
	"markdown",
	"markdown_inline",
	"nu",
	"query",
	"rust",
	"sql",
	"toml",
	"tsx",
	"typescript",
	"vimdoc",
	"vue",
	"yaml",
}

-- Install missing parsers (async, no-op if already installed)
local isnt_installed = function(lang)
	return #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) == 0
end
local to_install = vim.tbl_filter(isnt_installed, languages)
if #to_install > 0 then
	require("nvim-treesitter").install(to_install)
end

-- Collect filetypes matching those languages
local filetypes = {}
for _, lang in ipairs(languages) do
	for _, ft in ipairs(vim.treesitter.language.get_filetypes(lang)) do
		table.insert(filetypes, ft)
	end
end

-- Enable highlighting when a matching file is opened
vim.api.nvim_create_autocmd("FileType", {
	pattern = filetypes,
	desc = "Start tree-sitter",
	callback = function(ev)
		vim.treesitter.start(ev.buf)
	end,
})
