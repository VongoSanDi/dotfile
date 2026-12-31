-- Based on:
-- https://nvim-mini.org/MiniMax/configs/
-- https://github.com/bbkane/dotfiles/blob/master/nvim/dot-config/nvim
-- https://github.com/mohamad-supangat/nvim
-- https://github.com/pkazmier/nvim
-- https://github.com/craftzdog/dotfiles/tree/master/dot_config/nvim

if vim.loader then
	vim.loader.enable()
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.cmds")

vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
	{ src = "https://github.com/nvim-mini/mini.icons", name = "mini.icons" },
	{ src = "https://github.com/nvim-mini/mini.files", name = "mini.files" },
	{ src = "https://github.com/nvim-mini/mini.statusline", name = "mini.statusline" },
	{ src = "https://github.com/nvim-mini/mini.pick", name = "mini.pick" },
	{ src = "https://github.com/nvim-mini/mini.pairs", name = "mini.pairs" },
	{ src = "https://github.com/nvim-mini/mini.clue", name = "mini.clue" },
	{ src = "https://github.com/nvim-mini/mini.bufremove", name = "mini.bufremove" },
	{ src = "https://github.com/nvim-mini/mini.hipatterns", name = "mini.hipatterns" },
	{ src = "https://github.com/nvim-mini/mini.tabline", name = "mini.tabline" },
	{ src = "https://github.com/nvim-mini/mini.ai", name = "mini.ai" },
	{ src = "https://github.com/nvim-mini/mini.extra", name = "mini.extra" },
	{ src = "https://github.com/nvim-mini/mini.diff", name = "mini.diff" },
	{ src = "https://github.com/nvim-mini/mini-git", name = "mini.git" },
	{ src = "https://github.com/nvim-mini/mini.indentscope", name = "mini.indentscope" },
	{ src = "https://github.com/nvim-mini/mini.notify", name = "mini.notify" },
	{ src = "https://github.com/nvim-mini/mini.completion", name = "mini.completion" },
	{ src = "https://github.com/nvim-mini/mini.snippets", name = "mini.snippets" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", name = "nvim-treesitter" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", name = "nvim-treesitter-textobjects" },
	{ src = "https://github.com/neovim/nvim-lspconfig", name = "nvim-lspconfig" },
	{ src = "https://github.com/stevearc/conform.nvim", name = "conform.nvim" },
	{ src = "https://github.com/rafamadriz/friendly-snippets", name = "friendly-snippets" },
	{ src = "https://github.com/smart-splits-nvim/smart-splits.nvim", name = "smart-splits" },
	{ src = "https://github.com/smart-splits-nvim/backend-kitty", name = "smart-splits-backend-kitty" },
	{ src = "https://github.com/windwp/nvim-ts-autotag", name = "nvim-ts-autotag" },
	{ src = "https://github.com/seblyng/roslyn.nvim", name = "roslyn.nvim" },
})

-- Load plugin configurations (lua/plugins/init.lua)
require("plugins")
