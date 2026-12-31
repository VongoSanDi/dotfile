-- https://github.com/seblyng/roslyn.nvim

return {
	cmd = { "roslyn-language-server", "--stdio" },
	-- Enable codelens only for the active buffer
	on_attach = function(_, bufnr)
		local group = vim.api.nvim_create_augroup("roslyn_codelens_" .. bufnr, { clear = true })
		local function set(on)
			if vim.api.nvim_buf_is_valid(bufnr) then
				vim.lsp.codelens.enable(on, { bufnr = bufnr })
			end
		end

		set(vim.api.nvim_get_current_buf() == bufnr)

		vim.api.nvim_create_autocmd("BufEnter", {
			group = group,
			buffer = bufnr,
			callback = function()
				set(true)
			end,
		})
		vim.api.nvim_create_autocmd("BufLeave", {
			group = group,
			buffer = bufnr,
			callback = function()
				set(false)
			end,
		})
	end,
	settings = {
		["csharp|inlay_hints"] = {
			csharp_enable_inlay_hints_for_implicit_object_creation = true,
			csharp_enable_inlay_hints_for_implicit_variable_types = true,
			dotnet_enable_inlay_hints_for_parameters = true,
			dotnet_enable_inlay_hints_for_literal_parameters = true,
		},
		["csharp|code_lens"] = {
			dotnet_enable_references_code_lens = false,
			dotnet_enable_tests_code_lens = true,
		},
		["csharp|formatting"] = {
			dotnet_organize_imports_on_format = true,
		},
		["csharp|completion"] = {
			dotnet_show_completion_items_from_unimported_namespaces = true,
			dotnet_show_name_completion_suggestions = true,
			csharp_enable_inlay_hints_for_implicit_variable_types = true,
			csharp_enable_inlay_hints_for_lambda_parameter_types = true,
			csharp_enable_inlay_hints_for_types = true,
			dotnet_enable_inlay_hints_for_indexer_parameters = true,
			dotnet_enable_inlay_hints_for_object_creation_parameters = true,
			dotnet_enable_inlay_hints_for_other_parameters = true,
			dotnet_enable_inlay_hints_for_parameters = true,
			dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
			dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
			dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
		},
	},
}
