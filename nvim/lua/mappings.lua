require "nvchad.mappings"

local map = vim.keymap.set

-- Tmux Navigator: move between Neovim splits and tmux panes
map("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "window left" })
map("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "window right" })
map("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "window down" })
map("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "window up" })

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<Esc>")
map("n", "cp", "ggVGy", { desc = "Copy whole file" })
map("n", "<leader>mp", "<cmd>MarkdownPreview<CR>")
map("n", "<leader>n", "<cmd>nohlsearch<CR>")
map("n", "<leader>a", "<cmd>AerialToggle left<CR>")

vim.opt.relativenumber = true
