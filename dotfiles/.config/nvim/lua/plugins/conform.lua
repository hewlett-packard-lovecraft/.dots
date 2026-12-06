-- Plugin: https://github.com/stevearc/conform.nvim
-- Formatting, with the LSP as a fallback for filetypes without a formatter.

return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>F",
				function()
					require("conform").format({ async = true })
				end,
				mode = "",
				desc = "Format buffer",
			},
		},
		---@type conform.setupOpts
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				-- Conform will run multiple formatters sequentially
				python = { "isort", "black" },
				-- Use a sub-list to run only the first available formatter
				javascript = { "prettierd", "prettier", stop_after_first = true },
				jsonc = { "prettierd", "prettier", stop_after_first = true },
				plaintex = { "latexindent" },
				tex = { "latexindent" },
				assembly = { "asmfmt" },
				asm = { "asmfmt" },
			},
			default_format_opts = { lsp_format = "fallback" },
			format_on_save = {
				-- These options will be passed to conform.format(). The timeout
				-- covers the whole formatter chain; isort + black need ~400-550ms.
				timeout_ms = 1000,
			},
		},
		init = function()
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr"
		end,
	},
}
