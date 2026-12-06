return {
	-- Toggle comments. Loaded at startup so its maps win over Neovim's built-in
	-- gc/gcc maps.
	{
		"numToStr/Comment.nvim",
		lazy = false,
		opts = {},
	},

	-- Autopair
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},

	-- Jump anywhere with `s`
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		---@type Flash.Config
		opts = {},
		-- stylua: ignore
		keys = {
			{ "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
			{ "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
			{ "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
			{ "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
			{ "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
		},
	},

	-- Subword motion
	{
		"chrisgrieser/nvim-spider",
		opts = {
			skipInsignificantPunctuation = false,
			consistentOperatorPending = false, -- see the README for details
			subwordMovement = true,
		},
		keys = {
			{ "w", "<cmd>lua require('spider').motion('w')<CR>", mode = { "n", "o", "x" } },
			{ "e", "<cmd>lua require('spider').motion('e')<CR>", mode = { "n", "o", "x" } },
			{ "b", "<cmd>lua require('spider').motion('b')<CR>", mode = { "n", "o", "x" } },
			{
				"<C-f>",
				"<Esc>l<cmd>lua require('spider').motion('w')<CR>i",
				mode = { "i" },
			},
			{
				"<C-b>",
				"<Esc><cmd>lua require('spider').motion('b')<CR>i",
				mode = { "i" },
			},
		},
	},

	-- various text objects
	{
		"chrisgrieser/nvim-various-textobjs",
		event = "VeryLazy",
		opts = {
			keymaps = {
				useDefaults = true,
			},
		},
	},
	"michaeljsmith/vim-indent-object",
	"wellle/targets.vim",
}
