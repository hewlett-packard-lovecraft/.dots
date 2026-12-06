-- Plugin: https://github.com/igorlfs/nvim-dap-view
-- DAP setup: debug adapters and the dap-view layout.
-- Keymaps are declared in plugins/nvim-dap.lua, next to the lazy-loading.

local dap = require("dap")
local dv = require("dap-view")

-- configure dapview layout
dv.setup({
	winbar = {
		show = true,
		-- You can add a "console" section to merge the terminal with the other views
		sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl" },
		-- Must be one of the sections declared above
		default_section = "watches",
	},
	windows = {
		-- absolute when >= 1, otherwise a fraction of the editor size
		size = 12,
		terminal = {
			-- 'left'|'right'|'above'|'below': Terminal position in layout
			position = "right",
			-- List of debug adapters for which the terminal should be ALWAYS hidden
			hide = {},
		},
	},
})

-- Automatically open help in vertical split
vim.api.nvim_create_autocmd({ "FileType" }, {
	group = vim.api.nvim_create_augroup("DapView", { clear = true }),
	pattern = { "dap-view" }, -- dap-repl is set by `nvim-dap`
	command = "wincmd B",
})

-- dapview auto-open
dap.listeners.before.attach["dap-view-config"] = function()
	dv.open()
end
dap.listeners.before.launch["dap-view-config"] = function()
	dv.open()
end
-- dap.listeners.before.event_terminated["dap-view-config"] = function()
-- 	dv.close()
-- end
-- dap.listeners.before.event_exited["dap-view-config"] = function()
-- 	dv.close()
-- end

-- Map q to quit in nvim-dap-view filetypes:
vim.api.nvim_create_autocmd({ "FileType" }, {
	group = "DapView",
	pattern = { "dap-view", "dap-view-term", "dap-repl" }, -- dap-repl is set by `nvim-dap`
	callback = function(evt)
		vim.keymap.set("n", "q", "<C-w>q", { silent = true, buffer = evt.buf })
	end,
})

-- Debug adapters
-----------------
-- python comes from nixpkgs (python3Packages.debugpy). The C++ ("cppdbg") and
-- bash adapters are installed by Mason instead, see plugins/mason.lua.
dap.adapters.python = {
	type = "executable",
	command = "debugpy-adapter",
}
