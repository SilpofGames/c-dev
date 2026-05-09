local M = {}
local config = require("c-dev").config

function M.run_valgrind()
  local file = vim.fn.expand("%:p")
  local name = vim.fn.fnamemodify(file, ":t:r")
  local dir = vim.fn.fnamemodify(file, ":p:h")
  local cwd = vim.fn.getcwd()
  
  local exec = ""
  
  -- If there's a Makefile, check for standard build/app
  if vim.fn.filereadable(cwd .. "/Makefile") == 1 then
    exec = cwd .. "/" .. config.build_dir .. "/app"
  elseif vim.fn.isdirectory(dir .. "/" .. config.build_dir) == 1 then
    exec = dir .. "/" .. config.build_dir .. "/" .. name
  else
    exec = dir .. "/" .. name
  end

  if vim.fn.executable(exec) == 0 then
    vim.notify("Executable not found: " .. exec .. ". Compile first.", vim.log.levels.ERROR)
    return
  end
  
  local cmd = string.format("valgrind %s %s", config.valgrind_flags, vim.fn.shellescape(exec))
  vim.notify("Running Valgrind...", vim.log.levels.INFO)
  
  vim.cmd("vnew")
  vim.fn.termopen(cmd)
end

return M
