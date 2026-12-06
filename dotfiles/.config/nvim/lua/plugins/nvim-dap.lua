-- Plugin: https://github.com/mfussenegger/nvim-dap
-- Debugger (DAP). The keymaps are declared here so that lazy.nvim can load
-- everything on the first F5; the setup itself is in lua/lsp-dap/dapconfig.lua.

-- vscode style binds:
-- F9: Toggle Breakpoint
-- F5: start/continue
-- Shift+F5: stop
-- F11 / shift+F11: step into/out
-- F10: Step over
-- Ctrl+F10: Run to cursor
-- Ctrl+K Ctrl+I: show hover (also F1)

return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"igorlfs/nvim-dap-view",
			{ "theHamsta/nvim-dap-virtual-text", opts = {} },
			-- installs the two debug adapters nixpkgs does not have (see mason.lua)
			"jay-babu/mason-nvim-dap.nvim",
		},
		keys = {
			-- dapview
			{
				"<leader>vv",
				function()
					require("dap-view").toggle()
				end,
				desc = "Toggle nvim-dap-view",
			},
			{ "<leader>vc", "<cmd>DapViewJump console<CR>", desc = "Go to nvim-dap-view console" },
			{ "<leader>vw", "<cmd>DapViewJump watches<CR>", desc = "Go to nvim-dap-view watch" },
			{ "<leader>ve", "<cmd>DapViewJump exceptions<CR>", desc = "Go to nvim-dap-view exceptions" },
			{ "<leader>vb", "<cmd>DapViewJump breakpoints<CR>", desc = "Go to nvim-dap-view breakpoints" },
			{ "<leader>dx", "<cmd>DapViewWatch<CR>", desc = "Add expression with nvim-dap-view" },
			{
				"<leader>vs",
				function()
					local widgets = require("dap.ui.widgets")
					widgets.centered_float(widgets.scopes, { border = "rounded" })
				end,
				desc = "View scopes with nvim-dap-view",
			},
			{
				"<leader>vh",
				function()
					require("dap.ui.widgets").hover(nil, { border = "rounded" })
				end,
				desc = "Hover mode with nvim-dap-view (F3)",
			},

			-- dap
			{
				"<F9>",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Toggle breakpoint",
			},
			{
				"<F5>",
				function()
					require("dap").continue()
				end,
				desc = "Continue (F5)",
			},
			-- S+F5 = <F17>
			{
				"<F17>",
				function()
					require("dap").terminate()
				end,
				desc = "Stop (S-F5)",
			},
			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
				desc = "Step into (F11)",
			},
			-- S-F11 = <F23>
			{
				"<F23>",
				function()
					require("dap").step_out()
				end,
				desc = "Step out (Shift+F11)",
			},
			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "Step over (F10)",
			},
			-- C-F10 = <F34>
			{
				"<F34>",
				function()
					require("dap").run_to_cursor()
				end,
				desc = "Run to cursor (Control + F10)",
			},
			{
				"<C-K><C-I>",
				function()
					require("dap.ui.widgets").hover(nil, { border = "rounded" })
				end,
				desc = "Show hover (Ctrl+k, Ctrl+i), F1",
			},
			{
				"<F3>",
				function()
					require("dap.ui.widgets").hover(nil, { border = "rounded" })
				end,
				desc = "Show hover <F3>",
			},
			{
				"<leader>da",
				function()
					require("dap").continue()
				end,
				desc = "Continue (F5)",
			},
			{
				"<leader>dd",
				function()
					require("dap").step_over()
				end,
				desc = "Step over (F10)",
			},
			{
				"<leader>df",
				function()
					require("dap").step_into()
				end,
				desc = "Step into (F11)",
			},
			{
				"<leader>dg",
				function()
					require("dap").step_out()
				end,
				desc = "Step out (Shift+F11)",
			},
			{
				"<leader>dr",
				function()
					require("dap").restart()
				end,
				desc = "Restart",
			},
			{
				"<leader>ds",
				function()
					require("dap").pause()
				end,
				desc = "Pause",
			},
			{
				"<leader>dv",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Toggle breakpoint (F9)",
			},
			{
				"<leader>dt",
				function()
					require("dap").terminate()
				end,
				desc = "Stop (Shift+F5)",
			},
			{
				"<leader>dC",
				function()
					require("dap").run_to_cursor()
				end,
				desc = "Run to cursor (Control + F10)",
			},
			{
				"<leader>dl",
				function()
					require("dap.ext.vscode").load_launchjs()
				end,
				desc = "Load .vscode/launch.json",
			},
		},
		config = function()
			require("lsp-dap/dapconfig")
		end,
	},
}
