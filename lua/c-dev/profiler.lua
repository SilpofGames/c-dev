local M = {}
local config = require("c-dev").config

function M.run_profiler()
  local file = vim.fn.expand("%:p")
  local name = vim.fn.expand("%:t:r")
  local dir = vim.fn.expand("%:p:h")
  
  local exec = dir .. "/" .. name .. "_gprof"
  
  local cmd = string.format("%s -Wall -pg %s -o %s", config.compiler, vim.fn.shellescape(file), vim.fn.shellescape(exec))
  vim.notify("Compiling for profiling...", vim.log.levels.INFO)
  vim.fn.system(cmd)
  
  if vim.v.shell_error ~= 0 then
    vim.notify("Profiler compile failed.", vim.log.levels.ERROR)
    return
  end
  
  vim.notify("Running binary to generate gmon.out...", vim.log.levels.INFO)
  vim.fn.system(string.format("cd %s && %s", vim.fn.shellescape(dir), vim.fn.shellescape(exec)))
  
  local gmon = dir .. "/gmon.out"
  if vim.fn.filereadable(gmon) == 0 then
    vim.notify("gmon.out not found.", vim.log.levels.ERROR)
    return
  end
  
  vim.notify("Analyzing with gprof...", vim.log.levels.INFO)
  local output = vim.fn.system(string.format("cd %s && gprof %s gmon.out", vim.fn.shellescape(dir), vim.fn.shellescape(exec)))
  
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(output, "\n"))
  
  vim.cmd("vnew")
  local win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(win, buf)
  vim.cmd("setlocal readonly")
end

return M
