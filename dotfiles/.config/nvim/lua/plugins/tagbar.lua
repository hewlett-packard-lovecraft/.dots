return {
	-- Tag viewer (needs ctags on the PATH)
	{
		"preservim/tagbar",
		cmd = "TagbarToggle",
		keys = {
			{ "<leader>z", "<cmd>TagbarToggle<cr>", desc = "Tagbar" },
		},
	},
}
