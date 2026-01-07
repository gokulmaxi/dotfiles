local autosave_group = vim.api.nvim_create_augroup("autosave", { clear = true })

vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave", "InsertLeave", "TextChanged" }, {
  group = autosave_group,
  callback = function()
    if vim.bo.buftype ~= "" then
      return
    end
    if not vim.bo.modifiable or vim.bo.readonly then
      return
    end
    if vim.api.nvim_buf_get_name(0) == "" then
      return
    end
    vim.cmd("silent! update")
  end,
})
