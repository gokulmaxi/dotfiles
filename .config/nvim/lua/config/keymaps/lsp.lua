local map = vim.keymap.set
local diagnostics_virtual_lines = true

map("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
map("n", "gr", vim.lsp.buf.references, { desc = "References" })
map("n", "gI", vim.lsp.buf.implementation, { desc = "Go to Implementation" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover" })

map("n", "<leader>cd", vim.lsp.buf.definition, { desc = "Definition" })
map("n", "<leader>cr", vim.lsp.buf.references, { desc = "References" })
map("n", "<leader>ci", vim.lsp.buf.implementation, { desc = "Implementation" })
map("n", "<leader>ch", vim.lsp.buf.hover, { desc = "Hover" })
map("n", "<leader>cR", vim.lsp.buf.rename, { desc = "Rename" })
map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
map("n", "<leader>cs", vim.lsp.buf.document_symbol, { desc = "Document Symbols" })
map("n", "<leader>cS", vim.lsp.buf.workspace_symbol, { desc = "Workspace Symbols" })
map("n", "<leader>cf", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format Buffer" })

map("n", "<leader>cL", function()
  diagnostics_virtual_lines = not diagnostics_virtual_lines
  vim.diagnostic.config({ virtual_lines = diagnostics_virtual_lines })
end, { desc = "Toggle Diagnostic Virtual Lines" })

map("n", "<leader>td", "<cmd>TerraformDocOpen<cr>", { desc = "Terraform Docs" })
