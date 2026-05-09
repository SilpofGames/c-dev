local M = {}

function M.generate_doxygen()
  local pos = vim.api.nvim_win_get_cursor(0)
  local row = pos[1] - 1
  local line = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1]
  
  if not line or line == "" then
    vim.notify("No function signature found on current line.", vim.log.levels.WARN)
    return
  end
  
  -- Basic regex for: return_type func_name(args...)
  local func_name, args_str = line:match("%w+%s+(%w+)%s*%((.*)%)")
  
  if not func_name then
    vim.notify("Could not parse function signature on current line.", vim.log.levels.WARN)
    return
  end
  
  local doc = {
    "/**",
    " * @brief TODO: Describe " .. func_name,
    " *"
  }
  
  if args_str and args_str ~= "void" and args_str:match("%w") then
    -- split args by comma
    for arg in args_str:gmatch("[^,]+") do
      -- try to extract parameter name (last word)
      local param_name = arg:match("(%w+)%s*$")
      if param_name then
        table.insert(doc, " * @param " .. param_name .. " TODO: description")
      end
    end
  end
  
  table.insert(doc, " * @return TODO: description")
  table.insert(doc, " */")
  
  vim.api.nvim_buf_set_lines(0, row, row, false, doc)
  vim.notify("Doxygen comment inserted.", vim.log.levels.INFO)
end

return M
