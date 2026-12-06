-----------------------------------------------------------
-- Autocommand functions
-----------------------------------------------------------

-- Define autocommands with Lua APIs
-- See: h:api-autocmd, h:augroup

local augroup = vim.api.nvim_create_augroup -- Create/get autocommand group
local autocmd = vim.api.nvim_create_autocmd -- Create autocommand

-- General settings:
--------------------

-- Highlight on yank
augroup("YankHighlight", { clear = true })
autocmd("TextYankPost", {
	group = "YankHighlight",
	callback = function()
		vim.hl.on_yank({ higroup = "IncSearch", timeout = 1000 })
	end,
})

-- Remove whitespace on save
augroup("TrimWhitespace", { clear = true })
autocmd("BufWritePre", {
	group = "TrimWhitespace",
	pattern = "*",
	command = ":%s/\\s\\+$//e",
})

-- Don't auto commenting new lines
augroup("FormatOptions", { clear = true })
autocmd("BufEnter", {
	group = "FormatOptions",
	pattern = "*",
	command = "set fo-=c fo-=r fo-=o",
})

-- Settings for filetypes:
--------------------------

-- Disable line length marker
augroup("setLineLength", { clear = true })
autocmd("Filetype", {
	group = "setLineLength",
	pattern = { "text", "markdown", "html", "xhtml", "javascript", "typescript" },
	command = "setlocal cc=0",
})

-- Set indentation to 2 spaces
augroup("setIndent", { clear = true })
autocmd("Filetype", {
	group = "setIndent",
	pattern = { "xml", "html", "xhtml", "css", "scss", "javascript", "typescript", "yaml", "lua" },
	command = "setlocal shiftwidth=2 tabstop=2",
})

-- Open help in a vertical split
augroup("HelpWindow", { clear = true })
autocmd("FileType", {
	group = "HelpWindow",
	pattern = { "help", "man" },
	command = "wincmd L",
})

-- Terminal settings:
---------------------

-- Open a terminal on the right tab
vim.api.nvim_create_user_command("Term", "botright vsplit term://$SHELL", {})

-- Close terminal buffer on process exit
augroup("Terminal", { clear = true })
autocmd("BufLeave", {
	group = "Terminal",
	pattern = "term://*",
	command = "stopinsert",
})
