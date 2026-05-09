local M = {}

function M.setup_dap()
  local ok, dap = pcall(require, "dap")
  if not ok then
    vim.notify("nvim-dap is not installed.", vim.log.levels.ERROR)
    return false
  end
  
  dap.adapters.cppdbg = {
    id = 'cppdbg',
    type = 'executable',
    command = 'OpenDebugAD7',
  }
  
  dap.configurations.cpp = {
    {
      name = "Launch file",
      type = "cppdbg",
      request = "launch",
      program = function()
        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
      end,
      cwd = '${workspaceFolder}',
      stopAtEntry = true,
      setupCommands = {  
        { 
           text = '-enable-pretty-printing',
           description =  'enable pretty printing',
           ignoreFailures = false 
        },
      },
    },
  }
  
  dap.configurations.c = dap.configurations.cpp
  vim.notify("DAP for C/C++ configured successfully.", vim.log.levels.INFO)
  return true
end

function M.start_debug()
  local ok, dap = pcall(require, "dap")
  if not ok then
    vim.notify("nvim-dap is not installed.", vim.log.levels.ERROR)
    return
  end
  if M.setup_dap() then
    dap.continue()
  end
end

return M
