local map = vim.keymap.set

map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

map("n", "<leader>w", ":write<CR>", { desc = "Save file" })
map("n", "<leader>q", ":quit<CR>", { desc = "Quit window" })
map("n", "<leader>h", ":nohlsearch<CR>", { desc = "Clear search" })
map("n", "<leader>e", ":Ex<CR>", { desc = "File explorer" })
