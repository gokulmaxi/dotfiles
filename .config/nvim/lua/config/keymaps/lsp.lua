local map = vim.keymap.set
local diagnostics_virtual_lines = true

map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gr", vim.lsp.buf.references, { desc = "References" })
map("n", "gI", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover" })

map("n", "<leader>cd", vim.lsp.buf.definition, { desc = "Definition" })
map("n", "<leader>cr", vim.lsp.buf.references, { desc = "References" })
map("n", "<leader>ci", vim.lsp.buf.implementation, { desc = "Implementation" })
map("n", "<leader>ch", vim.lsp.buf.hover, { desc = "Hover" })
map("n", "<leader>cR", vim.lsp.buf.rename, { desc = "Rename" })
map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>cs", vim.lsp.buf.document_symbol, { desc = "Document symbols" })
map("n", "<leader>cS", vim.lsp.buf.workspace_symbol, { desc = "Workspace symbols" })
map("n", "<leader>cf", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })

map("n", "<leader>cL", function()
  diagnostics_virtual_lines = not diagnostics_virtual_lines
  vim.diagnostic.config({ virtual_lines = diagnostics_virtual_lines })
end, { desc = "Toggle diagnostic virtual lines" })

map("n", "<leader>td", "<cmd>TerraformDocOpen<cr>", { desc = "Terraform doc" })
