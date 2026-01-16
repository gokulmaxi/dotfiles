local map = vim.keymap.set

map("n", "<leader><leader>", "<cmd>Telescope find_files<cr>", { desc = "Find Files" })
map("n", "<leader>tf", "<cmd>Telescope find_files<cr>", { desc = "Find Files" })
map("n", "<leader>tg", "<cmd>Telescope live_grep<cr>", { desc = "Live Grep" })
map("n", "<leader>tb", "<cmd>Telescope buffers<cr>", { desc = "Buffers" })
map("n", "<leader>th", "<cmd>Telescope help_tags<cr>", { desc = "Help Tags" })
map("n", "<leader>gh", "<cmd>Telescope git_bcommits<cr>", { desc = "File History" })
