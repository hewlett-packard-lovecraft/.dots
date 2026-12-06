return {
	-- Colorscheme
	{
		"Mofiqul/vscode.nvim",
		lazy = false, -- make sure we load this during startup if it is your main colorscheme
		priority = 1000,
		config = function()
			require("vscode").setup({
				transparent = false,
				style = "dark",
			})
			vim.cmd([[colorscheme vscode]])
		end,
	},
}
