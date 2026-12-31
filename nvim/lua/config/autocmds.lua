-- Create an augroup to group custom autocommands and prevent duplicate triggers on config reload
local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Briefly highlight yanked (copied) text for visual feedback
vim.api.nvim_create_autocmd("TextYankPost", {
	group = augroup,
	callback = function()
		vim.hl.hl_op()
	end,
})

-- resize splits if window got resized
vim.api.nvim_create_autocmd({ "VimResized" }, {
	group = augroup,
	callback = function()
		local current_tab = vim.fn.tabpagenr()
		vim.cmd("tabdo wincmd =")
		vim.cmd("tabnext " .. current_tab)
	end,
})

-- close some filetypes with <q>
vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	pattern = {
		"PlenaryTestPopup",
		"checkhealth",
		"dap-float",
		"dbout",
		"gitsigns-blame",
		"grug-far",
		"help",
		"lspinfo",
		"neotest-output",
		"neotest-output-panel",
		"neotest-summary",
		"notify",
		"qf",
		"spectre_panel",
		"startuptime",
		"tsplayground",
	},
	callback = function(event)
		vim.bo[event.buf].buflisted = false
		vim.schedule(function()
			vim.keymap.set("n", "q", function()
				vim.cmd("close")
				pcall(vim.api.nvim_buf_delete, event.buf, { force = true })
			end, {
				buffer = event.buf,
				silent = true,
				desc = "Quit buffer",
			})
		end)
	end,
})

-- Use 'omnifunc' with mini.completion's LSP source (sets up only when an LSP attaches)
vim.api.nvim_create_autocmd("LspAttach", {
	group = augroup,
	desc = "Set 'omnifunc'",
	callback = function(ev)
		vim.bo[ev.buf].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
	end,
})

-- Auto-update treesitter parsers on plugin update
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

-- Sync smart-splits' kitty resize kitten into dotfiles whenever backend-kitty is installed or updated
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("pack_build_hooks", { clear = true }),
	callback = function(ev)
		local data = ev.data
		if data.spec.name ~= "smart-splits-backend-kitty" then
			return
		end
		if data.kind ~= "install" and data.kind ~= "update" then
			return
		end

		local script = data.path .. "/kitten/install_relative_resize.lua"
		vim.system({ "nvim", "-l", script }, { cwd = data.path }, function(res)
			vim.schedule(function()
				if res.code == 0 then
					vim.notify("relative_resize.py installé", vim.log.levels.INFO)
				else
					vim.notify("Échec install_relative_resize: " .. (res.stderr or ""), vim.log.levels.ERROR)
				end
			end)
		end)
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client and client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
		end
	end,
})

-- Highlight namespace used on the window that will receive the opened file
-- The receiving window will become a little bit white
local highlight_ns = vim.api.nvim_create_namespace("highlight_minifiles_target")
vim.api.nvim_set_hl(highlight_ns, "Normal", { link = "Visual" })
vim.api.nvim_set_hl(highlight_ns, "SignColumn", { link = "Visual" })

vim.api.nvim_create_autocmd("User", {
	pattern = "MiniFilesExplorerOpen",
	desc = "Highlight target window",
	callback = function()
		-- Only highlight when there is more than one non-floating window
		local count = 0
		for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
			if vim.api.nvim_win_get_config(w).relative == "" then
				count = count + 1
			end
		end
		if count == 1 then
			return
		end

		local target = require("mini.files").get_explorer_state().target_window
		local orig_ns = vim.api.nvim_get_hl_ns({ winid = target })
		vim.api.nvim_win_set_hl_ns(target, highlight_ns)

		vim.api.nvim_create_autocmd("User", {
			pattern = "MiniFilesExplorerClose",
			once = true,
			callback = function()
				if vim.api.nvim_win_is_valid(target) then
					vim.api.nvim_win_set_hl_ns(target, orig_ns ~= -1 and orig_ns or 0)
				end
			end,
		})
	end,
})

-- Auto-update roslyn lsp when roslyn.nvim is updated
local roslyn_feed = "https://pkgs.dev.azure.com/azure-public/vside/_packaging/vs-impl/nuget/v3/index.json"

local function roslyn_update()
	vim.system({
		"dotnet",
		"tool",
		"update",
		"-g",
		"roslyn-language-server",
		"--prerelease",
		"--source",
		roslyn_feed,
	}, {}, function(r)
		vim.schedule(function()
			vim.notify(
				r.code == 0 and vim.trim(r.stdout) or (r.stderr ~= "" and r.stderr or r.stdout),
				-- r.code == 0 and "roslyn-language-server updated" or (r.stderr ~= "" and r.stderr or r.stdout),
				r.code == 0 and vim.log.levels.INFO or vim.log.levels.ERROR
			)
		end)
	end)
end

vim.api.nvim_create_user_command("RoslynUpdate", roslyn_update, {})

vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("roslyn_server_update", { clear = true }),
	callback = function(ev)
		if ev.data.spec.name == "roslyn.nvim" and ev.data.kind == "update" then
			roslyn_update()
		end
	end,
})

-- Run the `source.organizeImports` code action synchronously for every attached
-- client that offers it (gopls and ruff both do). Source actions apply to the
-- whole file regardless of the range, so a cursor-position range is fine.
local function organize_imports(bufnr, timeout_ms)
	for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
		if client:supports_method("textDocument/codeAction") then
			local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
			params.context = { only = { "source.organizeImports" }, diagnostics = {} }
			local resp = client:request_sync("textDocument/codeAction", params, timeout_ms, bufnr)
			for _, action in pairs((resp or {}).result or {}) do
				if vim.startswith(action.kind or "", "source.organizeImports") then
					local edit = action.edit
					-- Some servers defer the edit until codeAction/resolve.
					if not edit and action.data then
						local resolved = client:request_sync("codeAction/resolve", action, timeout_ms, bufnr)
						edit = resolved and resolved.result and resolved.result.edit
					end
					if edit then
						vim.lsp.util.apply_workspace_edit(edit, client.offset_encoding)
					end
				end
			end
		end
	end
end

vim.api.nvim_create_autocmd("BufWritePre", {
	group = augroup,
	callback = function(args)
		organize_imports(args.buf, 2000)
		require("conform").format({ bufnr = args.buf, timeout_ms = 1000 })
	end,
})

--Set fold configuration for mini.git
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "git", "diff" },
	desc = "Set fold configuration for mini.git",
	callback = function()
		vim.opt_local.foldmethod = "expr"
		vim.opt_local.foldexpr = "v:lua.MiniGit.diff_foldexpr()"
	end,
})
