return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false, -- the plugin does not support lazy-loading
		build = ":TSUpdate",
		config = function()
			local parsers = {
				"bash",
				"c",
				"cpp",
				"css",
				"html",
				"javascript",
				"json",
				"lua",
				"python",
				"rust",
				"tsx",
				"typescript",
				"vim",
				"yaml",
			}
			-- filetypes that should be highlighted with treesitter (latex is
			-- deliberately left to vimtex)
			local filetypes = {
				"bash",
				"sh",
				"c",
				"cpp",
				"css",
				"html",
				"javascript",
				"javascriptreact",
				"json",
				"jsonc",
				"lua",
				"python",
				"rust",
				"typescript",
				"typescriptreact",
				"vim",
				"yaml",
			}

			-- Compiling a parser needs `tree-sitter` (pkgs.tree-sitter) and a C
			-- compiler on the PATH. Parsers already installed are left alone.
			if vim.fn.executable("tree-sitter") == 1 then
				require("nvim-treesitter").install(parsers)
			end

			-- Highlighting itself is provided by Neovim (:h treesitter-highlight)
			local group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true })
			vim.api.nvim_create_autocmd("FileType", {
				group = group,
				pattern = filetypes,
				callback = function(args)
					pcall(vim.treesitter.start, args.buf)
				end,
			})

			-- Parsers are installed asynchronously, so re-check buffers that are
			-- already open once an install finishes.
			vim.api.nvim_create_autocmd("User", {
				group = group,
				pattern = "TSUpdate",
				callback = function()
					for _, buf in ipairs(vim.api.nvim_list_bufs()) do
						if
							vim.api.nvim_buf_is_loaded(buf)
							and vim.tbl_contains(filetypes, vim.bo[buf].filetype)
						then
							pcall(vim.treesitter.start, buf)
						end
					end
				end,
			})
		end,
	},
}
