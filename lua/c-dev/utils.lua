local M = {}

function M.switch_header_source()
  local current_file = vim.fn.expand("%:p")
  local ext = vim.fn.fnamemodify(current_file, ":e")
  local root = vim.fn.fnamemodify(current_file, ":r")
  
  local target_ext = ""
  if ext == "c" or ext == "cpp" then
    target_ext = "h"
  elseif ext == "h" or ext == "hpp" then
    target_ext = "c"
  else
    vim.notify("Not a C/C++ source or header file", vim.log.levels.ERROR)
    return
  end
  
  local target_file = root .. "." .. target_ext
  if vim.fn.filereadable(target_file) == 1 then
    vim.cmd("edit " .. target_file)
  else
    vim.notify("File not found: " .. target_file, vim.log.levels.WARN)
  end
end

function M.format_file()
  local config = require("c-dev").config
  if config.auto_format then
    local file = vim.fn.expand("%:p")
    local cmd = config.format_cmd .. " " .. vim.fn.shellescape(file)
    vim.fn.system(cmd)
    vim.cmd("edit!")
    vim.notify("Formatted " .. vim.fn.expand("%:t"), vim.log.levels.INFO)
  end
end

function M.add_header_guard()
  local file = vim.fn.expand("%:t")
  local ext = vim.fn.expand("%:e")
  
  if ext ~= "h" and ext ~= "hpp" then
    vim.notify("Not a header file.", vim.log.levels.ERROR)
    return
  end
  
  local guard = file:upper():gsub("[^%w]", "_") .. "_"
  
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  table.insert(lines, 1, "#ifndef " .. guard)
  table.insert(lines, 2, "#define " .. guard)
  table.insert(lines, 3, "")
  table.insert(lines, "")
  table.insert(lines, "#endif // " .. guard)
  
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.notify("Added header guard: " .. guard, vim.log.levels.INFO)
end

return M
