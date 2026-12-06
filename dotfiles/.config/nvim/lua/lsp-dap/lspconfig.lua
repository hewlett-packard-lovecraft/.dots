-----------------------------------------------------------lspc
-- Neovim LSP configuration file
-----------------------------------------------------------

-- Plugin: nvim-lspconfig
-- url: https://github.com/neovim/nvim-lspconfig

-- The language servers themselves are installed by home-manager, not by
-- Mason. To add a server: add its Nix package to home-manager/home.nix, then
-- add its name to `servers` below. A name refers to nvim-lspconfig's
-- lsp/<name>.lua, see:
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/server_configurations.md
-- Autocompletion settings of "nvim-cmp" are defined in plugins/nvim-cmp.lua

-- Add additional capabilities supported by nvim-cmp
local capabilities = vim.lsp.protocol.make_client_capabilities()
local has_cmp_nvim_lsp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if has_cmp_nvim_lsp then
	capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end

-- Settings shared by every server.
-- Neovim already maps K, grn, gra, grr, gri, grt, gO, [d, ]d and <C-W>d when a
-- server attaches (`:h lsp-config`), so only the extras are mapped here.
vim.lsp.config("*", {
	capabilities = capabilities,
	on_attach = function(_, bufnr)
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "LSP: go to definition" })
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buffer = bufnr, desc = "LSP: go to declaration" })
	end,
})

-- Diagnostic settings:
-- see: `:help vim.diagnostic.config`
vim.diagnostic.config({
	update_in_insert = true,
	float = {
		focusable = false,
		style = "minimal",
		border = "rounded",
		source = "always",
		header = "",
		prefix = "",
	},
})

-- Show line diagnostics automatically in hover window
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	group = vim.api.nvim_create_augroup("DiagnosticFloat", { clear = true }),
	callback = function()
		vim.diagnostic.open_float(nil, { focus = false })
	end,
})

-- Lua: lazydev.nvim (plugins/lazydev.lua) fills in the library of the Neovim
-- API and of the installed plugins, so that `vim.*` and
-- `require("some-plugin")` are typed. `.luarc.json` in the config root is
-- what keeps the server's root at this directory instead of the whole
-- dotfiles repository.

-- Language servers setup. All of these are installed through home-manager.
local servers = {
	"bashls", -- bash-language-server
	"basedpyright", -- Python
	"clangd", -- C/C++
	"cssls", -- vscode-css-language-server
	"html", -- vscode-html-language-server
	"jsonls", -- vscode-json-language-server
	"lua_ls", -- lua-language-server (configured by lazydev.nvim)
	"nixd", -- Nix
	"ruff", -- Python
	"texlab", -- LaTeX
	"ts_ls", -- typescript-language-server
	"yamlls", -- yaml-language-server
	"gopls", -- Go
}

vim.lsp.enable(servers)
