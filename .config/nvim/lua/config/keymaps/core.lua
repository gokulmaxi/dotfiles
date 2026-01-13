local map = vim.keymap.set

map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

map("n", "<leader>w", ":write<CR>", { desc = "Save file" })
map("n", "<leader>q", ":quit<CR>", { desc = "Quit window" })
map("n", "<leader>h", ":nohlsearch<CR>", { desc = "Clear search" })
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "File tree" })

map("n", "<leader>wh", "<C-w>h", { desc = "Window left" })
map("n", "<leader>wj", "<C-w>j", { desc = "Window down" })
map("n", "<leader>wk", "<C-w>k", { desc = "Window up" })
map("n", "<leader>wl", "<C-w>l", { desc = "Window right" })
map("n", "<leader>wv", "<C-w>v", { desc = "Window split vertical" })
map("n", "<leader>ws", "<C-w>s", { desc = "Window split horizontal" })
map("n", "<leader>wc", "<C-w>c", { desc = "Window close" })
map("n", "<leader>wo", "<C-w>o", { desc = "Window close others" })
map("n", "<leader>w=", "<C-w>=", { desc = "Window equalize" })
