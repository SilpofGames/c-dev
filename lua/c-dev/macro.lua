local M = {}

function M.expand_macro()
  local file = vim.fn.expand("%:p")
  local word = vim.fn.expand("<cword>")
  
  if not word or word == "" then
    vim.notify("No word under cursor.", vim.log.levels.WARN)
    return
  end
  
  local cmd = string.format("gcc -E %s", vim.fn.shellescape(file))
  local output = vim.fn.systemlist(cmd)
  
  if vim.v.shell_error ~= 0 then
    vim.notify("Macro expansion failed.", vim.log.levels.ERROR)
    return
  end
  
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, output)
  
  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  
  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
    style = "minimal",
    border = "rounded"
  })
  
  vim.cmd("setlocal filetype=c")
  vim.notify("Expanded macros for " .. vim.fn.expand("%:t"), vim.log.levels.INFO)
end

return M
