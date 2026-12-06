-- Plugin: https://github.com/folke/lazydev.nvim
-- Configures lua-language-server for Neovim: types and docs for the `vim.*`
-- API and for the plugins installed by lazy.nvim. Successor of the archived
-- neodev.nvim. The server itself is enabled in lua/lsp-dap/lspconfig.lua.

return {
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				-- add types for any extra plugins here, for example:
				-- { path = "trouble.nvim", words = { "trouble" } },
			},
		},
	},
}
