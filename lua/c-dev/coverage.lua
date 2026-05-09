local M = {}
local config = require("c-dev").config
local ns_id = vim.api.nvim_create_namespace("c_dev_coverage")

function M.run_coverage()
  local file = vim.fn.expand("%:p")
  local name = vim.fn.expand("%:t:r")
  local dir = vim.fn.expand("%:p:h")
  
  local exec = dir .. "/" .. name .. "_cov"
  
  local cmd = string.format("%s -Wall -fprofile-arcs -ftest-coverage %s -o %s", config.compiler, vim.fn.shellescape(file), vim.fn.shellescape(exec))
  vim.notify("Compiling for coverage...", vim.log.levels.INFO)
  vim.fn.system(cmd)
  
  if vim.v.shell_error ~= 0 then
    vim.notify("Coverage compile failed.", vim.log.levels.ERROR)
    return
  end
  
  vim.fn.system(vim.fn.shellescape(exec))
  vim.fn.system(string.format("gcov %s", vim.fn.shellescape(file)))
  
  local gcov_file = name .. ".c.gcov"
  if vim.fn.filereadable(gcov_file) == 0 then
    vim.notify("Failed to read gcov output.", vim.log.levels.ERROR)
    return
  end
  
  local lines = vim.fn.readfile(gcov_file)
  vim.api.nvim_buf_clear_namespace(0, ns_id, 0, -1)
  
  for _, line in ipairs(lines) do
    local count_str, line_num_str = line:match("^%s*([^:]+):%s*(%d+):")
    if count_str and line_num_str then
      local line_num = tonumber(line_num_str) - 1
      if count_str:match("#####") then
        pcall(vim.api.nvim_buf_add_extmark, 0, ns_id, line_num, 0, {
          sign_text = "M",
          sign_hl_group = "ErrorMsg",
          line_hl_group = "DiffDelete"
        })
      elseif count_str:match("%d+") and tonumber(count_str) > 0 then
        pcall(vim.api.nvim_buf_add_extmark, 0, ns_id, line_num, 0, {
          sign_text = "C",
          sign_hl_group = "SuccessMsg",
          line_hl_group = "DiffAdd"
        })
      end
    end
  end
  
  vim.notify("Coverage applied! Red=Missed, Green=Covered", vim.log.levels.INFO)
end

return M
