local M = {}
local config = require("c-dev").config

local function get_exec()
  local file = vim.fn.expand("%:p")
  local name = vim.fn.expand("%:t:r")
  local dir = vim.fn.expand("%:p:h")
  local cwd = vim.fn.getcwd()
  
  local exec = ""
  if vim.fn.filereadable(cwd .. "/Makefile") == 1 then
    exec = cwd .. "/" .. config.build_dir .. "/app"
  elseif vim.fn.isdirectory(dir .. "/" .. config.build_dir) == 1 then
    exec = dir .. "/" .. config.build_dir .. "/" .. name
  else
    exec = dir .. "/" .. name
  end
  return exec
end

function M.objdump()
  local exec = get_exec()
  if vim.fn.executable(exec) == 0 then
    vim.notify("Executable not found. Compile first.", vim.log.levels.ERROR)
    return
  end
  
  vim.notify("Running objdump...", vim.log.levels.INFO)
  vim.cmd("vnew")
  vim.fn.termopen("objdump -d " .. vim.fn.shellescape(exec))
end

function M.hexdump()
  local exec = get_exec()
  if vim.fn.executable(exec) == 0 then
    vim.notify("Executable not found. Compile first.", vim.log.levels.ERROR)
    return
  end
  
  vim.notify("Running xxd...", vim.log.levels.INFO)
  vim.cmd("vnew")
  vim.fn.termopen("xxd " .. vim.fn.shellescape(exec))
end

return M
