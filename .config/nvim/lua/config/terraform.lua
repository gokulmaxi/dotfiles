local group = vim.api.nvim_create_augroup("terraform_resource_name", { clear = true })

vim.api.nvim_create_autocmd("TextChangedI", {
  group = group,
  pattern = { "*.tf", "*.tfvars", "*.hcl" },
  callback = function()
    local row = vim.api.nvim_win_get_cursor(0)[1] - 1
    local line = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1]
    if not line then
      return
    end
    local updated = line:gsub('^(%s*resource%s+"[^"]+"%s+)"name"(%s*{?)', '%1"this"%2', 1)
    if updated ~= line then
      vim.api.nvim_buf_set_lines(0, row, row + 1, false, { updated })
    end
  end,
})
