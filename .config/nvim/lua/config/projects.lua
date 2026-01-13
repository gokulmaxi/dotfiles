local M = {}

local history_path = vim.fn.stdpath("data") .. "/project_nvim/project_history"

local function read_history()
  if vim.fn.filereadable(history_path) == 0 then
    return {}
  end

  local lines = vim.fn.readfile(history_path)
  if #lines == 0 then
    return {}
  end

  local content = table.concat(lines, "\n")
  local ok, decoded = pcall(vim.fn.json_decode, content)
  if ok and type(decoded) == "table" and vim.tbl_islist(decoded) then
    local projects = {}
    for _, item in ipairs(decoded) do
      if type(item) == "string" then
        table.insert(projects, item)
      end
    end
    if #projects > 0 then
      return projects
    end
  end

  local projects = {}
  for _, line in ipairs(lines) do
    local path = vim.trim(line)
    if path ~= "" then
      table.insert(projects, path)
    end
  end

  return projects
end

function M.switch_recent(index)
  local projects = read_history()
  local path = projects[index]
  if not path or path == "" then
    vim.notify("No recent project at index " .. index, vim.log.levels.WARN)
    return
  end

  vim.cmd("cd " .. vim.fn.fnameescape(path))
  vim.notify("Project: " .. path)
end

return M
