local M = {}

function M.generate_graph()
  local file = vim.fn.expand("%:p")
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  
  local deps = {}
  for _, line in ipairs(lines) do
    local include = line:match('^#include%s+["<]([^">]+)[">]')
    if include then
      table.insert(deps, include)
    end
  end
  
  if #deps == 0 then
    vim.notify("No includes found.", vim.log.levels.WARN)
    return
  end
  
  local mermaid = {
    "graph TD;",
    string.format("  Main[\"%s\"]", vim.fn.expand("%:t"))
  }
  
  for _, dep in ipairs(deps) do
    local clean_dep = dep:gsub("[^%w]", "_")
    table.insert(mermaid, string.format("  Main --> %s[\"%s\"]", clean_dep, dep))
  end
  
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, mermaid)
  
  vim.cmd("vnew")
  local win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(win, buf)
  vim.cmd("setlocal filetype=mermaid")
  
  vim.notify("Include graph generated! (Use a markdown/mermaid previewer to see)", vim.log.levels.INFO)
end

return M
