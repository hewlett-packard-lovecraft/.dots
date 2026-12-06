return {
	-- Icons
	{ "nvim-tree/nvim-web-devicons", lazy = true },

	-- Statusline
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
			"lewis6991/gitsigns.nvim",
		},
		opts = {
			options = {
				theme = "codedark",
				disabled_filetypes = {
					winbar = {
						"dap-view",
						"dap-repl",
						"dap-view-term",
					},
				},
			},
		},
	},

	-- Indent guides
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			indent = {
				char = "▏",
			},
			exclude = {
				filetypes = {
					"lspinfo",
					"packer",
					"checkhealth",
					"help",
					"man",
					"dashboard",
					"git",
					"markdown",
					"text",
					"terminal",
					"NvimTree",
				},
				buftypes = {
					"terminal",
					"nofile",
					"quickfix",
					"prompt",
				},
			},
		},
	},

	-- Keymap popup
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},

	-- neovim-qt (see ginit.vim)
	"equalsraf/neovim-gui-shim",
}
