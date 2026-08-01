require('plugins.blink-cmp')
require('plugins.blink-indent')
require('plugins.blink-pairs')
require('plugins.catppuccin')
require('plugins.conform')
-- require('plugins.gitsigns')
require('plugins.dap')
--require("plugins.lint") Not charged for now because I don't need it, I'll try the linters in the builtin LSP ?
require('plugins.mini-ai')
require('plugins.mini-bufremove')
require('plugins.mini-diff')
require('plugins.mini-pick')
require('plugins.mini-extra')
require('plugins.mini-surround')
require('plugins.mini-statusline')
require('plugins.rustaceanvim') -- Must be loaded before Neotest since neotest need the adapter from this plugin
require('plugins.neotest')
require('plugins.todo-comments')
require('plugins.which-key')

-- LSP
require('plugins.lsp')
