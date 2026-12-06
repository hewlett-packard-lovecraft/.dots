return {
	-- Workspaces (projects) and sessions
	{
		"natecraddock/workspaces.nvim",
		cmd = {
			"WorkspacesOpen",
			"WorkspacesAdd",
			"WorkspacesAddDir",
			"WorkspacesRemove",
			"WorkspacesRemoveDir",
			"WorkspacesRename",
			"WorkspacesList",
			"WorkspacesListDirs",
			"WorkspacesSyncDirs",
		},
		keys = {
			{ "<leader>fw", "<cmd>WorkspacesOpen<cr>", desc = "Open workspace" },
		},
		dependencies = {
			"natecraddock/sessions.nvim",
			"nvim-telescope/telescope.nvim", -- provides the picker
		},
		-- sessions.nvim is a dependency, so it is already set up (see below)
		config = function()
			require("workspaces").setup({
				path = vim.fn.stdpath("data") .. "/workspaces",
				hooks = {
					open = { "Telescope find_files", "SessionsLoad" },
				},
			})
		end,
	},

	{
		"natecraddock/sessions.nvim",
		cmd = { "SessionsLoad", "SessionsSave", "SessionsStop" },
		keys = {
			{ "<leader>sl", "<cmd>SessionsLoad<cr>", desc = "Load session" },
			{ "<leader>ss", "<cmd>SessionsSave<cr>", desc = "Save session" },
			{ "<leader>st", "<cmd>SessionsStop<cr>", desc = "Stop session" },
		},
		opts = {
			events = { "WinEnter" },
			session_filepath = vim.fn.stdpath("data") .. "/sessions",
			absolute = true,
		},
	},
}
