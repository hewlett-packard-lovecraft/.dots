-- Neovim init file

-- Must be set before anything else: lazy.nvim resolves <leader> in keymaps
-- while it starts up, so a leader set later is silently ignored.
vim.g.mapleader = ","
vim.g.maplocalleader = ","

if vim.g.vscode then
	-- VSCode extension
	require("vsc/lazy")
	require("vsc/options")
	require("vsc/keymaps")
else
	-- ordinary Neovim
	require("core/options")
	require("core/autocmd")
	require("core/keymaps")
	require("core/lazy") -- also loads every spec in lua/plugins/
	require("lsp-dap/lspconfig")
end
