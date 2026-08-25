-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
local map = vim.keymap.set
local del = vim.keymap.del

-- Normal mode: remap J to split line instead of joining
map("n", "O", "a<CR><Esc>k$", { desc = "Insert newline in front of cursor without moving" })

-- in lua/config/keymaps.lua
map("n", "J", "Jh", { desc = "Insert newline at cursor without moving" })

-- LazyVim specific keymaps
map("n", "<leader>ll", ":Lazy<CR>", { desc = "Open Lazy" })
del("n", "<leader>L")
map("n", "<leader>lL", function()
   LazyVim.news.changelog()
end, { desc = "LazyVim Changelog" })
map("n", "<leader>ls", ":Lazy sync<CR>", { desc = "Lazy Sync" })

-- Better navigation
map("n", "gg", "gg0", { desc = "Go to top of file" })
map("n", "G", "G$", { desc = "Go to bottom of file" })

-- Files
map("n", "<leader>bw", ":w<CR>", { desc = "Write buffer" })
map("n", "<leader>bW", ":wa<CR>", { desc = "Write all buffers" })
map("n", "<leader>qw", ":wqa<CR>", { desc = "Write & Quit All" })

-- QOL
map("n", "<leader>pc", "A/*  */<ESC>2hi", { desc = "Insert a C-style comment at the end of the line" })
map("n", "<leader>pC", "o/*  */<ESC>2hi", { desc = "Insert a C-style comment on the next line" })
map("n", "<leader>pt", "A/* TODO  */<ESC>2hi", { desc = "Insert a C-style comment" })
