local M = {}
local config = require("c-dev").config

function M.start_gdb_tui()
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
  
  if vim.fn.executable(exec) == 0 then
    vim.notify("Executable not found. Compile first.", vim.log.levels.ERROR)
    return
  end
  
  local buf = vim.api.nvim_create_buf(false, true)
  
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.9)
  
  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
    style = "minimal",
    border = "double"
  })
  
  vim.fn.termopen("gdb -tui " .. vim.fn.shellescape(exec))
  vim.cmd("startinsert")
end

return M
