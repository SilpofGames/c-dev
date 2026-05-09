local M = {}
local config = require("c-dev").config

local function get_executable_name()
  local file = vim.fn.expand("%:p")
  local name = vim.fn.fnamemodify(file, ":t:r")
  local dir = vim.fn.fnamemodify(file, ":p:h")
  
  -- If we're in a standard project structure with a Makefile, the binary might be in build/app
  if vim.fn.filereadable(vim.fn.getcwd() .. "/Makefile") == 1 then
    return vim.fn.getcwd() .. "/" .. config.build_dir .. "/app"
  end

  if vim.fn.isdirectory(dir .. "/" .. config.build_dir) == 1 then
    return dir .. "/" .. config.build_dir .. "/" .. name
  else
    return dir .. "/" .. name
  end
end

function M.compile()
  local file = vim.fn.expand("%:p")
  local ext = vim.fn.expand("%:e")
  local cwd = vim.fn.getcwd()
  
  -- Check for Makefile in current working directory first
  if vim.fn.filereadable(cwd .. "/Makefile") == 1 then
    vim.notify("Makefile found in project root, running make...", vim.log.levels.INFO)
    local output = vim.fn.system("make -C " .. cwd)
    if vim.v.shell_error ~= 0 then
      vim.notify("Compilation failed:\n" .. output, vim.log.levels.ERROR)
      return false
    end
    vim.notify("Compilation successful!", vim.log.levels.INFO)
    return true
  end

  if ext ~= "c" and ext ~= "cpp" then
    vim.notify("Not a C/C++ file and no Makefile found.", vim.log.levels.ERROR)
    return false
  end
  
  -- Single file compile
  local out_file = get_executable_name()
  local cmd = string.format("%s %s %s -o %s", config.compiler, config.default_flags, vim.fn.shellescape(file), vim.fn.shellescape(out_file))
  
  vim.notify("Compiling: " .. cmd, vim.log.levels.INFO)
  local output = vim.fn.system(cmd)
  
  if vim.v.shell_error ~= 0 then
    vim.notify("Compilation failed:\n" .. output, vim.log.levels.ERROR)
    return false
  end
  
  vim.notify("Compilation successful!", vim.log.levels.INFO)
  return true
end

function M.run()
  local exec = get_executable_name()
  
  if vim.fn.executable(exec) == 0 then
    vim.notify("Executable not found: " .. exec, vim.log.levels.ERROR)
    return
  end
  
  -- Run in terminal
  vim.cmd("split | terminal " .. exec)
  vim.cmd("startinsert")
end

function M.compile_and_run()
  if M.compile() then
    M.run()
  end
end

return M
