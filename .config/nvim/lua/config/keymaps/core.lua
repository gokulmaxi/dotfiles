local map = vim.keymap.set

map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

map("n", "<leader>w", ":write<CR>", { desc = "Write File" })
map("n", "<leader>q", ":quit<CR>", { desc = "Quit Window" })
map("n", "<leader>h", ":nohlsearch<CR>", { desc = "Clear Search Highlight" })
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "File Explorer" })
map("n", "<leader>r", "<cmd>source $MYVIMRC<cr>", { desc = "Reload Config" })

map("n", "<leader>bp", "<cmd>bprevious<cr>", { desc = "Previous Buffer" })
map("n", "<leader>bn", "<cmd>bnext<cr>", { desc = "Next Buffer" })

map("n", "<leader>wh", "<C-w>h", { desc = "Window Left" })
map("n", "<leader>wj", "<C-w>j", { desc = "Window Down" })
map("n", "<leader>wk", "<C-w>k", { desc = "Window Up" })
map("n", "<leader>wl", "<C-w>l", { desc = "Window Right" })
map("n", "<leader>wv", "<C-w>v", { desc = "Window Split Vertical" })
map("n", "<leader>ws", "<C-w>s", { desc = "Window Split Horizontal" })
map("n", "<leader>wc", "<C-w>c", { desc = "Window Close" })
map("n", "<leader>wo", "<C-w>o", { desc = "Window Close Others" })
map("n", "<leader>w=", "<C-w>=", { desc = "Window Equalize" })
