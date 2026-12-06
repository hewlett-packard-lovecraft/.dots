return {
	-- Fuzzy finder
	-- Keybinds are declared here so that lazy.nvim can load telescope on demand.
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"nvim-telescope/telescope-ui-select.nvim",
			"nvim-telescope/telescope-dap.nvim",
		},
		cmd = "Telescope",
		keys = {
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Telescope find_files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Telescope live_grep" },
			{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Telescope buffers" },
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Telescope help_tags" },
			-- convenient keybinds for buffer and help
			{ "<leader>b", "<cmd>Telescope buffers<cr>", desc = "Telescope buffers" },
			{ "<leader>h", "<cmd>Telescope help_tags<cr>", desc = "Telescope help_tags" },
		},
		config = function()
			local telescope = require("telescope")

			telescope.setup({
				defaults = { file_ignore_patterns = { ".git/", "node_modules/" } },
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({
							-- even more opts
						}),

						-- pseudo code / specification for writing custom displays, like the one
						-- for "codeactions"
						-- specific_opts = {
						--   [kind] = {
						--     make_indexed = function(items) -> indexed_items, width,
						--     make_displayer = function(widths) -> displayer
						--     make_display = function(displayer) -> function(e)
						--     make_ordinal = function(e) -> string
						--   },
						--   -- for example to disable the custom builtin "codeactions" display
						--      do the following
						--   codeactions = false,
						-- }
					},
				},
			})

			telescope.load_extension("ui-select")
			telescope.load_extension("workspaces")
			telescope.load_extension("dap")
		end,
	},
}
