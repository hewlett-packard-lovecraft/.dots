return {
	-- File browser
	{
		"stevearc/oil.nvim",
		lazy = false, -- takes over from netrw as the default file explorer
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "<leader>fe", "<cmd>Oil<cr>", desc = "Oil file browser" },
		},
		opts = {
			default_file_explorer = true,
		},
	},
}
