-- General keymaps. Plugin keymaps live with their spec in lua/plugins/*.lua.
-- The leader key is set at the top of init.lua.

-- Alternate split keys (alt + hjkl)
vim.keymap.set("n", "<A-k>", ":wincmd k<CR>", { silent = true })
vim.keymap.set("n", "<A-j>", ":wincmd j<CR>", { silent = true })
vim.keymap.set("n", "<A-h>", ":wincmd h<CR>", { silent = true })
vim.keymap.set("n", "<A-l>", ":wincmd l<CR>", { silent = true })

-- Tab shortcuts (control h/l)
vim.keymap.set("n", "<C-l>", ":tabnext<CR>", { silent = true })
vim.keymap.set("n", "<C-h>", ":tabprevious<CR>", { silent = true })

-----------------------------------------------------------
-- Neovim shortcuts
-----------------------------------------------------------

-- Clear search highlighting
vim.keymap.set("n", "<leader>c", ":nohl<CR>", { silent = true })

-- Toggle auto-indenting for code paste
vim.keymap.set("n", "<F2>", ":set invpaste paste?<CR>")

-- Reload configuration without restart nvim
vim.keymap.set("n", "<leader>r", ":so %<CR>", { silent = true })

-- Fast saving
vim.keymap.set("n", "<leader>w", ":w<CR>", { silent = true })

-----------------------------------------------------------
-- Terminal shortcuts
-----------------------------------------------------------

vim.keymap.set("n", "<C-t>", ":Term<CR>") -- open
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { silent = true }) -- exit
