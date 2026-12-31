local map = vim.keymap.set

local nmap_leader = function(suffix, rhs, desc)
	map("n", "<Leader>" .. suffix, rhs, { desc = desc })
end
local xmap_leader = function(suffix, rhs, desc)
	map("x", "<Leader>" .. suffix, rhs, { desc = desc })
end

-- Disable the recording
vim.keymap.set("n", "q", "<Nop>")

-- ============================================================================
-- BETTER NAVIGATION
-- ============================================================================

-- When a long line wraps visually across multiple screen lines, normal `j`/`k`
-- jumps over the entire wrapped line. Using `gj`/`gk` moves down/up one visual
-- screen line at a time, unless a count is given (e.g., `5j` still jumps 5 real lines).
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- `<C-d>` scrolls down half a page; `<C-u>` scrolls up half a page.
-- Chaining `zz` immediately re-centers the screen vertically on the cursor line,
-- so you never lose track of where your cursor landed after scrolling.
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

-- By default, `n` searches forward after `/` and backward after `?`.
-- This forces `n` to ALWAYS search forward and `N` to ALWAYS search backward.
-- `zv` automatically opens any closed folds around the match, and `zz` centers the screen.
map("n", "n", "'Nn'[v:searchforward].'zvzz'", { expr = true, desc = "Next Search Result" })
map("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("n", "N", "'nN'[v:searchforward].'zvzz'", { expr = true, desc = "Prev Search Result" })
map("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
map("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })

-- ============================================================================
-- WINDOWS & SPLITS
-- ============================================================================

-- Switch focus between split windows using Ctrl + h/j/k/l instead of pressing Ctrl-w first
-- map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
-- map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
-- map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
-- map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })
-- Switch focus between split windows using Ctrl + h/j/k/l (Neovim <-> Kitty)
map("n", "<C-h>", function()
	require("smart-splits").move_cursor_left()
end, { desc = "Move left" })
map("n", "<C-j>", function()
	require("smart-splits").move_cursor_down()
end, { desc = "Move down" })
map("n", "<C-k>", function()
	require("smart-splits").move_cursor_up()
end, { desc = "Move up" })
map("n", "<C-l>", function()
	require("smart-splits").move_cursor_right()
end, { desc = "Move right" })

-- Resize active split window by 2 rows/columns using Ctrl + Arrow keys
-- map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
-- map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
-- map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
-- map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })
-- Resize active split window using Alt + h/j/k/l (Neovim <-> Kitty)
map("n", "<C-Left>", function()
	require("smart-splits").resize_left()
end, { desc = "Resize left" })
map("n", "<C-Down>", function()
	require("smart-splits").resize_down()
end, { desc = "Resize down" })
map("n", "<C-Up>", function()
	require("smart-splits").resize_up()
end, { desc = "Resize up" })
map("n", "<C-Right>", function()
	require("smart-splits").resize_right()
end, { desc = "Resize right" })

-- Mnemonic window splits: `-` draws a horizontal line, `|` draws a vertical line
map("n", "<leader>-", "<C-W>s", { desc = "Split Window Below", remap = true })
map("n", "<leader>|", "<C-W>v", { desc = "Split Window Right", remap = true })
map("n", "<leader>bdw", "<C-W>c", { desc = "Delete Window", remap = true })

-- Cycle through open buffers using Shift + H / Shift + L
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })

-- Manage tab pages (workspaces containing their own window layouts)
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>l", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>h", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- ============================================================================
-- EDITING & ERGONOMICS
-- ============================================================================
--
map({ "i", "c" }, "<A-BS>", "<C-W>", { desc = "Delete word" })
map("v", "<BS>", '"_d', { desc = "Delete without copy to clipboard" })

-- Move current line or visual selection up/down with Alt + j/k.
-- `==` and `gv=gv` automatically re-indent the moved code to match its new scope.
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- Indent selected lines left/right with `<` or `>`.
-- `gv` immediately re-selects the previous visual selection so you can indent multiple times.
map("x", "<", "<gv", { desc = "Indent Left" })
map("x", ">", ">gv", { desc = "Indent Right" })

-- Normally, pasting over selected text overwrites your clipboard with the replaced text.
-- Using the black-hole register (_) deletes the selection without overwriting your yank, then P pastes it.
xmap_leader("p", [["_dP]], "Paste without overwriting register")

-- `<C-g>u` splits the undo history inside Insert mode after punctuation.
-- Pressing `u` later undoes sentence-by-sentence instead of wiping out everything typed at once.
map("i", ",", ",<c-g>u")
map("i", ".", ".<c-g>u")
map("i", ";", ";<c-g>u")

-- Insert a new line below/above, toggle a comment on it via built-in `gcc`, and enter Insert mode
map("n", "gco", "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Below" })
map("n", "gcO", "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Above" })

-- ============================================================================
-- FILES & UI
-- ============================================================================

-- Pressing Escape clears active search highlights (`:noh`) before behaving like normal Escape
map({ "i", "n", "s" }, "<esc>", function()
	vim.cmd("noh")
	return "<esc>"
end, { expr = true, desc = "Escape and Clear hlsearch" })

-- ============================================================================
-- TERMINAL (NUSHELL)
-- ============================================================================
-- TODO via un plugin term
-- In terminal mode, a single `<Esc>` is sent to the running shell (e.g., Nushell vi-mode).
-- Pressing `<Esc>` twice quickly sends `<C-\><C-n>` to exit terminal input and return to Normal mode.
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit Terminal Mode" })
nmap_leader("TT", "<Cmd>horizontal term<CR>", "Terminal (horizontal)")
nmap_leader("Tt", "<Cmd>vertical term<CR>", "Terminal (vertical)")

-- ============================================================================
-- DIAGNOSTICS & QUICKFIX
-- ============================================================================

-- Helper function to jump to the next/previous LSP diagnostic (error, warning, hint)
-- and automatically open its floating explanation popup (`float = true`).
local diagnostic_goto = function(next, severity)
	return function()
		vim.diagnostic.jump({
			count = (next and 1 or -1) * vim.v.count1,
			severity = severity and vim.diagnostic.severity[severity] or nil,
			float = true,
		})
	end
end
map("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
map("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
map("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
map("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
map("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
map("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })

-- Navigate through entries in the Quickfix list (compiler errors, project-wide search results)
map("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
map("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })

-- ============================================================================
-- COMPLETION & PAIRS (mini.completion & mini.pairs)
-- ============================================================================
-- - `<Tab>` (Insert)   - select next completion item when popup menu is visible
-- - `<S-Tab>` (Insert) - select previous completion item when popup menu is visible
-- - `<CR>` (Insert)    - accept selected completion item or expand pair ('mini.pairs')

map("i", "<Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
end, { expr = true, desc = "Next completion item" })

map("i", "<S-Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
end, { expr = true, desc = "Previous completion item" })

map("i", "<CR>", function()
	-- Menu open and an item is selected: accept it
	if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ "selected" }).selected ~= -1 then
		return "<C-y>"
	end
	-- Otherwise let mini.pairs handle <CR> (pair expansion)
	return require("mini.pairs").cr()
end, { expr = true, replace_keycodes = true, desc = "Accept completion or pair CR" })

-- ============================================================================
-- MINI CLUE (BUFFERS & TABS)
-- ============================================================================
-- - `<Leader>bda` - switch to alternate (previous) buffer
-- - `<Leader>bdd` - delete current buffer (keeps window layout)
-- - `<Leader>bdo` - delete all other buffers and close duplicate splits

local function delete_other_buffers(force)
	local current_buf = vim.api.nvim_get_current_buf() -- Active buffer
	local current_win = vim.api.nvim_get_current_win() -- Active window

	-- 1. Close all other buffers (prompts if unsaved; leaves windows open)
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= current_buf and vim.bo[buf].buflisted then
			MiniBufremove.delete(buf, force or false)
		end
	end

	-- 2. Close duplicate splits (keeps splits where closing was canceled)
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if win ~= current_win and vim.api.nvim_win_get_buf(win) == current_buf then
			vim.api.nvim_win_close(win, false)
		end
	end
end

nmap_leader("bda", "<Cmd>b#<CR>", "Alternate (buffer)")
nmap_leader("bdd", "<Cmd>lua MiniBufremove.delete()<CR>", "Delete (buffer)")
nmap_leader("bdo", function()
	delete_other_buffers(false)
end, "Delete (other)")

-- ============================================================================
-- MINI CLUE (EXPLORE OPTION)
-- ============================================================================
-- - `<Leader>ed` - open file explorer at current working directory
-- - `<Leader>ef` - open file explorer at current buffer directory
-- - `<Leader>en` - show notification history ('mini.notify')
-- - `<Leader>eq` - toggle quickfix list (all)
-- - `<Leader>eQ` - toggle location list (buffer)
--
-- NOTE: inside 'mini.files' (also mapped to `-`), default mappings are:
-- `l` = enter directory / open file | `h` = go to parent directory
-- `q` = close explorer              | `=` = synchronize file system changes

local explore_quickfix = function()
	vim.cmd(vim.fn.getqflist({ winid = true }).winid ~= 0 and "cclose" or "copen")
end
local explore_locations = function()
	vim.cmd(vim.fn.getloclist(0, { winid = true }).winid ~= 0 and "lclose" or "lopen")
end

nmap_leader("ed", "<Cmd>lua MiniFiles.open()<CR>", "Explorer (cwd)")
nmap_leader("ef", function()
	local path = vim.uv.fs_realpath(vim.api.nvim_buf_get_name(0)) or vim.api.nvim_buf_get_name(0)
	MiniFiles.open(path ~= "" and path or nil)
end, "Explorer (buffer)")
nmap_leader("en", "<Cmd>lua MiniNotify.show_history()<CR>", "Notifications")
nmap_leader("eq", explore_quickfix, "Quickfix list (all)")
nmap_leader("eQ", explore_locations, "Location list (buffer)")
nmap_leader("eu", "<Cmd>Undotree<CR>", "Undotree")

-- ============================================================================
-- MINI CLUE (FUZZY FIND OPTION)
-- ============================================================================
-- - `<Leader>f/` - find history: search (`/`)
-- - `<Leader>f:` - find history: command (`:`)
-- - `<Leader>fa` - find staged hunks (all)
-- - `<Leader>fb` - find buffers (all)
-- - `<Leader>fc` - find commits (all)
-- - `<Leader>fC` - find commits (buffer)
-- - `<Leader>fd` - find diagnostics (buffer)
-- - `<Leader>fD` - find diagnostics (all)
-- - `<Leader>ff` - find files (all)
-- - `<Leader>fg` - find grep live (all)
-- - `<Leader>fG` - find grep word under cursor (all)
-- - `<Leader>fh` - find help tags
-- - `<Leader>fH` - find highlight groups
-- - `<Leader>fk` - find keymaps
-- - `<Leader>fl` - find lines (all)
-- - `<Leader>fL` - find lines (buffer)
-- - `<Leader>fm` - find unstaged hunks (all)
-- - `<Leader>fM` - find unstaged hunks (buffer)
-- - `<Leader>fr` - resume last picker
-- - `<Leader>fR` - find LSP references (all)
-- - `<Leader>fS` - find LSP symbols (buffer)

-- TODO: Sort notify history by date desc
nmap_leader("f/", '<Cmd>Pick history scope="/"<CR>', 'History: "/" (search)')
nmap_leader("f:", '<Cmd>Pick history scope=":"<CR>', 'History: ":" (command)')
nmap_leader("fa", '<Cmd>Pick git_hunks scope="staged"<CR>', "Staged hunks (all)")
nmap_leader("fb", "<Cmd>Pick buffers<CR>", "Buffers (all)")
nmap_leader("fc", "<Cmd>Pick git_commits<CR>", "Commits (all)")
nmap_leader("fC", '<Cmd>Pick git_commits path="%"<CR>', "Commits (buffer)")
nmap_leader("fd", '<Cmd>Pick diagnostic scope="current"<CR>', "Diagnostics (buffer)")
nmap_leader("fD", '<Cmd>Pick diagnostic scope="all"<CR>', "Diagnostics (all)")
nmap_leader("ff", "<Cmd>Pick files<CR>", "Files (all)")
nmap_leader("fg", "<Cmd>Pick grep_live<CR>", "Grep live (all)")
nmap_leader("fG", '<Cmd>Pick grep pattern="<cword>"<CR>', "Grep word (all)")
nmap_leader("fh", "<Cmd>Pick help<CR>", "Help tags")
nmap_leader("fH", "<Cmd>Pick hl_groups<CR>", "Highlight groups")
nmap_leader("fk", "<Cmd>Pick keymaps<CR>", "Keymaps")
nmap_leader("fl", '<Cmd>Pick buf_lines scope="all"<CR>', "Lines (all)")
nmap_leader("fL", '<Cmd>Pick buf_lines scope="current"<CR>', "Lines (buffer)")
-- nmap_leader("fL", '<Cmd>Pick buf_lines scope="current" preserve_order=true<CR>', "Lines (buffer)")
nmap_leader("fm", "<Cmd>Pick git_hunks<CR>", "Unstaged hunks (all)")
nmap_leader("fM", '<Cmd>Pick git_hunks path="%"<CR>', "Unstaged hunks (buffer)")
nmap_leader("fr", "<Cmd>Pick resume<CR>", "Resume picker")
nmap_leader("fR", '<Cmd>Pick lsp scope="references"<CR>', "References LSP (all)")
--nmap_leader('fs', pick_workspace_symbols_live,                  'Symbols workspace (live)')
nmap_leader("fS", '<Cmd>Pick lsp scope="document_symbol"<CR>', "Symbols LSP (buffer)")

-- ============================================================================
-- MINI CLUE (GIT OPTION)
-- ============================================================================
-- - `<Leader>ga` - show staged diff (buffer)
-- - `<Leader>gA` - show staged diff (all)
-- - `<Leader>gc` - git commit
-- - `<Leader>gC` - git commit --amend (replace previous commit)
-- - `<Leader>gd` - show unstaged diff (buffer)
-- - `<Leader>gD` - show unstaged diff (all)
-- - `<Leader>gl` - show git log (buffer, including renames)
-- - `<Leader>gL` - show git log (all)
-- - `<Leader>go` - toggle 'mini.diff' inline overlay (buffer)
-- - `<Leader>gs` - show git info at cursor / selection

-- Run a :Git command scoped to the current buffer using its resolved full path.
-- Fixes path mismatches when working from a subdirectory (e.g. monorepo/dotfiles)
-- or opening files through symlinks (e.g. ~/.config/nvim -> ~/.dotfile/nvim).
local function git_buf(cmd)
	local path = vim.uv.fs_realpath(vim.api.nvim_buf_get_name(0)) or vim.api.nvim_buf_get_name(0)
	if path == "" then
		return
	end
	vim.cmd(cmd .. " -- " .. vim.fn.fnameescape(path))
end

-- Format: "<short_hash> <YYYY-MM-DD> │ <commit_message>" sorted topologically
local git_log_cmd = [[Git log --pretty=format:\%h\ \%as\ │\ \%s --topo-order]]

nmap_leader("ga", function()
	git_buf("Git diff --cached")
end, "Staged diff (buffer)")
nmap_leader("gA", "<Cmd>Git diff --cached<CR>", "Staged diff (all)")
nmap_leader("gc", "<Cmd>Git commit<CR>", "Commit")
nmap_leader("gC", "<Cmd>Git commit --amend<CR>", "Commit amend")
nmap_leader("gd", function()
	git_buf("Git diff")
end, "Unstaged diff (buffer)")
nmap_leader("gD", "<Cmd>Git diff<CR>", "Unstaged diff (all)")
nmap_leader("gl", function()
	git_buf(git_log_cmd .. " --follow")
end, "Log (buffer)")
nmap_leader("gL", "<Cmd>" .. git_log_cmd .. "<CR>", "Log (all)")
nmap_leader("go", "<Cmd>lua MiniDiff.toggle_overlay()<CR>", "Overlay toggle (buffer)")
nmap_leader("gs", "<Cmd>lua MiniGit.show_at_cursor()<CR>", "Show at cursor")
xmap_leader("gs", "<Cmd>lua MiniGit.show_at_cursor()<CR>", "Show at selection")

-- ============================================================================
-- MINI CLUE (LANGUAGE OPTION)
-- ============================================================================
-- - `<Leader>la` - show available LSP code actions (cursor)
-- - `<Leader>ld` - show diagnostic details in floating window (cursor)
-- - `<Leader>lf` - format buffer or selection via 'conform.nvim'
-- - `<Leader>li` - go to implementation (cursor)
-- - `<Leader>lh` - show hover documentation (cursor)
-- - `<Leader>ll` - run LSP code lens (cursor)
-- - `<Leader>lr` - rename symbol via LSP (all)
-- - `<Leader>lR` - find all references to symbol (all)
-- - `<Leader>ls` - go to source definition (cursor)
-- - `<Leader>lS` - go to source declaration (cursor)
-- - `<Leader>lt` - go to type definition (cursor)

nmap_leader("la", "<Cmd>lua vim.lsp.buf.code_action()<CR>", "Code actions")
nmap_leader("ld", vim.diagnostic.open_float, "Diagnostics (cursor)")
nmap_leader("lf", "<Cmd>lua require('conform').format()<CR>", "Format (buffer)")
xmap_leader("lf", "<Cmd>lua require('conform').format()<CR>", "Format (selection)")
nmap_leader("li", "<Cmd>lua vim.lsp.buf.implementation()<CR>", "Implementation")
nmap_leader("lh", "<Cmd>lua vim.lsp.buf.hover()<CR>", "Hover")
nmap_leader("ll", "<Cmd>lua vim.lsp.codelens.run()<CR>", "Code lens")
nmap_leader("lr", "<Cmd>lua vim.lsp.buf.rename()<CR>", "Rename (all)")
nmap_leader("lR", "<Cmd>lua vim.lsp.buf.references()<CR>", "References (all)")
nmap_leader("ls", "<Cmd>lua vim.lsp.buf.definition()<CR>", "Source definition")
nmap_leader("lS", "<Cmd>lua vim.lsp.buf.declaration()<CR>", "Source declaration")
nmap_leader("lt", "<Cmd>lua vim.lsp.buf.type_definition()<CR>", "Type definition")

-- ============================================================================
-- TESTING
-- ============================================================================
-- TODO via neo-test ou equivalent
