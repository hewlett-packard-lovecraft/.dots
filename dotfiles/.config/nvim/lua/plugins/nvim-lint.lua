-- Plugin: https://github.com/mfussenegger/nvim-lint
-- Linters for things an LSP does not cover. The linters themselves are
-- installed by home-manager.

return {
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local lint = require("lint")

			-- Replaces nvim-lint's defaults, which name linters that are not
			-- installed here (vale, jsonlint, ...) and only produce errors.
			lint.linters_by_ft = {
				sh = { "shellcheck" },
				bash = { "shellcheck" },
			}

			vim.api.nvim_create_autocmd("BufWritePost", {
				group = vim.api.nvim_create_augroup("NvimLint", { clear = true }),
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
}
