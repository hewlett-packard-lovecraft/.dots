-- Plugin: https://github.com/mason-org/mason.nvim
-- Mason is only kept for debug adapters that nixpkgs does not package:
-- `cpptools` (the "cppdbg" adapter) and `bash-debug-adapter`. Language
-- servers, linters and formatters are installed by home-manager instead, so
-- they are not listed here. It is loaded together with nvim-dap.

return {
	{
		"mason-org/mason.nvim",
		lazy = true,
		opts = {
			-- Mason's bin goes AFTER the Nix binaries on the PATH, so that its
			-- leftovers cannot shadow the home-manager ones. mason-nvim-dap
			-- needs it on the PATH at all: it locates the adapters with exepath().
			PATH = "append",
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},
	{
		"jay-babu/mason-nvim-dap.nvim",
		lazy = true,
		dependencies = {
			"mason-org/mason.nvim",
			"mfussenegger/nvim-dap",
		},
		opts = {
			-- python comes from nixpkgs instead (python3Packages.debugpy)
			ensure_installed = { "cppdbg", "bash" },
			handlers = {}, -- use the default handler for each of them
		},
	},
}
