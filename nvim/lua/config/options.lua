-- === Apparence ===
vim.opt.number = true -- Numéros de ligne
vim.opt.relativenumber = true -- Numéros relatifs (utile pour 5j, 12k)
vim.opt.cursorline = true -- Surligne la ligne du curseur
vim.opt.cursorlineopt = "screenline,number" -- Show cursor line per screen line
vim.opt.signcolumn = "yes" -- Colonne de signes toujours visible (Git, diagnostics)
vim.opt.termguicolors = true -- Active les couleurs 24 bits (true color)
vim.opt.showmode = false -- Cache le mode (lualine l'affichera)
vim.opt.colorcolumn = "+1" -- Guide vertical
vim.opt.conceallevel = 2 -- Masque le balisage Markdown (*, **)
vim.opt.list = true -- Affiche les caractères invisibles (tabs, espaces finaux)
vim.opt.pumblend = 10 -- Transparence des menus popup
vim.opt.pumheight = 10 -- Nombre max d'éléments dans un menu popup
vim.opt.pummaxwidth = 100 -- Make popup menu not too wide
vim.opt.pumborder = "rounded" -- Use border in popup menu
vim.opt.smoothscroll = true
vim.opt.statuscolumn = "%s%=%{v:relnum?v:relnum:v:lnum} │ "
vim.opt.fillchars = {
	foldopen = "",
	foldclose = "",
	fold = " ",
	foldsep = " ",
	diff = "╱",
	eob = " ",
}
vim.opt.title = true
--vim.opt.cmdheight = 0 -- Command line height
vim.opt.messagesopt:append({ "timeout:5000", "maxheight:50" })

-- Pattern for a start of numbered list (used in `gw`). This reads as
-- "Start of list item is: at least one special character (digit, -, +, *)
-- possibly followed by punctuation (. or `)`) followed by at least one space".
vim.opt.formatlistpat = [[^\s*[0-9\-\+\*]\+[\.\)]*\s\+]]

-- === Pliage (Folding) ===
vim.opt.foldlevel = 99
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldtext = ""

-- === Indentation & Formatage ===
vim.opt.tabstop = 2 -- Une tabulation vaut 2 espaces à l'écran
vim.opt.softtabstop = 2 -- Soft tab stop
vim.opt.shiftwidth = 2 -- L'indentation automatique décale de 2 espaces
vim.opt.shiftround = true -- Arrondit l'indentation au multiple de shiftwidth
vim.opt.expandtab = true -- Insère des espaces au lieu de tabulations
vim.opt.smartindent = true -- Indentation intelligente après {, if, etc.
vim.opt.formatoptions = "jcroqlnt"
vim.opt.formatexpr = "v:lua.require'conform'.formatexpr()"

-- === Recherche & Fichiers ===
vim.opt.ignorecase = true -- Recherche insensible à la casse
vim.opt.smartcase = true -- SAUF si vous tapez une majuscule
vim.opt.hlsearch = true -- Surligne toutes les occurrences
vim.opt.incsearch = true -- Résultats en temps réel
vim.opt.inccommand = "nosplit" -- Aperçu en direct des remplacements (:s)
vim.opt.grepformat = "%f:%l:%c:%m"
vim.opt.grepprg = "rg --vimgrep"
vim.opt.wildmode = "longest:full,full" -- Autocomplétion de la ligne de commande
vim.opt.iskeyword:append("-") -- Treat dash as part of word
vim.opt.path:append("**") -- Include subdirectories in search
vim.opt.wildignore:append({ "*/node_modules/*", "*/bin/*", "*/obj/*", "*/dist/*", "*/.git/*" })
vim.opt.spelloptions = "camel"

-- === Navigation & Fenêtres ===
vim.opt.scrolloff = 10 -- Garde 10 lignes au-dessus/en-dessous du curseur
vim.opt.sidescrolloff = 8 -- Garde 8 colonnes à gauche/droite du curseur
vim.opt.splitright = true -- Les splits verticaux s'ouvrent à droite
vim.opt.splitbelow = true -- Les splits horizontaux s'ouvrent en bas
vim.opt.splitkeep = "screen" -- Évite le saut du texte à l'ouverture d'un split
vim.opt.winminwidth = 5 -- Largeur minimale d'une fenêtre
vim.opt.winborder = "rounded"
vim.opt.jumpoptions = "view"
vim.opt.virtualedit = "block" -- Curseur libre dans le vide en mode Bloc Visuel (Ctrl-V)
vim.opt.wrap = true -- Pas de retour à la ligne automatique
vim.opt.linebreak = true -- Si wrap activé, coupe aux mots entiers
vim.opt.breakindent = true -- Indent wrapped lines to match line start
vim.opt.breakindentopt = "list:-1" -- Add padding for lists (if 'wrap' is set)

-- === Comportement & Persistance ===
vim.opt.mouse = "" -- Souris desactivée partout
vim.opt.switchbuf = "usetab" -- Use already opened buffers when switching
vim.opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus" -- Presse-papier système
vim.opt.autowrite = true -- Sauvegarde auto avant certaines commandes
vim.opt.confirm = true -- Demande confirmation avant de quitter un fichier modifié
vim.opt.complete = ".,w,b,kspell" -- Use less sources
vim.opt.completeopt = "menuone,noinsert,noselect" -- Completion options
vim.opt.completetimeout = 100 -- Limit sources delay
vim.opt.spelllang = { "en", "fr" } -- Dictionnaires anglais et français
vim.opt.spellsuggest = "best,9"
vim.opt.timeoutlen = 300 -- Délai rapide pour déclencher which-key
vim.opt.shortmess:append({ W = true, I = true, c = true, C = true })
vim.opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }
vim.opt.undofile = true -- Historique d'annulation sauvegardé sur disque
vim.opt.undolevels = 10000 -- Jusqu'à 10 000 annulations
vim.opt.swapfile = false -- Pas de fichier swap
vim.opt.updatetime = 250 -- Réactivité accrue pour Git et les diagnostics LSP

-- === Cursor settings ===
vim.opt.guicursor =
	"n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

-- === Diff view ===
vim.opt.fillchars:append("diff:╱")

-- === For floating cmdline and messages ===
require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = {
			[""] = "msg",
			empty = "cmd",
			bufwrite = "msg",
			confirm = "cmd",
			emsg = "pager",
			echo = "msg",
			echomsg = "msg",
			echoerr = "pager",
			completion = "cmd",
			list_cmd = "pager",
			lua_error = "pager",
			lua_print = "msg",
			progress = "pager",
			rpc_error = "pager",
			quickfix = "msg",
			search_cmd = "cmd",
			search_count = "cmd",
			shell_cmd = "pager",
			shell_err = "pager",
			shell_out = "pager",
			shell_ret = "msg",
			undo = "msg",
			verbose = "pager",
			wildlist = "cmd",
			wmsg = "msg",
			typed_cmd = "cmd",
		},
	},
})
