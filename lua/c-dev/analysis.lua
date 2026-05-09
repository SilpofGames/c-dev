local M = {}

function M.run_cppcheck()
  if vim.fn.executable("cppcheck") == 0 then
    vim.notify("cppcheck is not installed or not in PATH.", vim.log.levels.ERROR)
    return
  end
  
  local file = vim.fn.expand("%:p")
  local ext = vim.fn.expand("%:e")
  
  if ext ~= "c" and ext ~= "cpp" and ext ~= "h" then
    vim.notify("Not a C/C++ file.", vim.log.levels.ERROR)
    return
  end
  
  local cmd = "cppcheck --enable=all --inconclusive --std=c11 " .. vim.fn.shellescape(file)
  vim.notify("Running cppcheck...", vim.log.levels.INFO)
  
  vim.cmd("split | terminal " .. cmd)
end

return M
