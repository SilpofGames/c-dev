local M = {}
local config = require("c-dev").config

function M.view_assembly()
  local file = vim.fn.expand("%:p")
  local ext = vim.fn.expand("%:e")
  
  if ext ~= "c" and ext ~= "cpp" then
    vim.notify("Not a C/C++ file.", vim.log.levels.ERROR)
    return
  end
  
  local out_file = vim.fn.expand("%:p:r") .. ".s"
  local cmd = string.format("%s %s -S %s -o %s", config.compiler, config.default_flags, vim.fn.shellescape(file), vim.fn.shellescape(out_file))
  
  vim.notify("Compiling to assembly...", vim.log.levels.INFO)
  local output = vim.fn.system(cmd)
  
  if vim.v.shell_error ~= 0 then
    vim.notify("Assembly generation failed:\n" .. output, vim.log.levels.ERROR)
    return
  end
  
  vim.cmd("vsplit " .. vim.fn.fnameescape(out_file))
  vim.cmd("setlocal filetype=asm")
  vim.cmd("setlocal readonly")
end

return M
