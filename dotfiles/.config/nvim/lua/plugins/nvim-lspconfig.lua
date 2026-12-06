-- Plugin: https://github.com/neovim/nvim-lspconfig
-- nvim-lspconfig only provides the server definitions (lsp/<name>.lua on the
-- runtimepath). Which servers are enabled, and their settings, live in
-- lua/lsp-dap/lspconfig.lua. The servers themselves are installed by
-- home-manager.

return {
	"neovim/nvim-lspconfig",
}
