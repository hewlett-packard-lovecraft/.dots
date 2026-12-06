-----------------------------------------------------------
-- Autocomplete configuration
-----------------------------------------------------------

-- Plugin: nvim-cmp
-- url: https://github.com/hrsh7th/nvim-cmp

return {
	{
		"hrsh7th/nvim-cmp",
		-- load cmp on InsertEnter
		event = "InsertEnter",
		-- these dependencies will only be loaded when cmp loads
		dependencies = {
			"L3MON4D3/LuaSnip",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-buffer",
			"saadparwaiz1/cmp_luasnip",
		},
		-- a function, because the mappings are built from the cmp module
		opts = function()
			local cmp = require("cmp")

			return {
				-- Load snippet support
				snippet = {
					expand = function(args)
						require("luasnip").lsp_expand(args.body)
					end,
				},

				-- Completion settings
				completion = {
					--completeopt = 'menu,menuone,noselect'
					keyword_length = 2,
				},

				-- Key mapping
				mapping = {
					["<C-n>"] = cmp.mapping.select_next_item(),
					["<C-p>"] = cmp.mapping.select_prev_item(),
					["<C-d>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.close(),
					["<Tab>"] = cmp.mapping.confirm({
						behavior = cmp.ConfirmBehavior.Replace,
						select = true,
					}),
					-- ["<CR>"] = cmp.mapping.confirm({
					-- 	behavior = cmp.ConfirmBehavior.Replace,
					-- 	select = true,
					-- }),

					-- Tab mapping
					-- ['<Tab>'] = function(fallback)
					--   if cmp.visible() then
					--     cmp.select_next_item()
					--   elseif luasnip.expand_or_jumpable() then
					--     luasnip.expand_or_jump()
					--   else
					--     fallback()
					--   end
					-- end,
					-- ['<S-Tab>'] = function(fallback)
					--   if cmp.visible() then
					--     cmp.select_prev_item()
					--   elseif luasnip.jumpable(-1) then
					--     luasnip.jump(-1)
					--   else
					--     fallback()
					--   end
					-- end
				},

				-- Load sources, see: https://github.com/topics/nvim-cmp
				sources = {
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
					{ name = "path" },
					{ name = "buffer" },
				},
			}
		end,
	},
}
