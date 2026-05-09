local M = {}

function M.run_godbolt()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local source = table.concat(lines, "\n")
  
  local tmp_source = vim.fn.tempname() .. ".c"
  vim.fn.writefile(lines, tmp_source)
  
  local json_payload = vim.fn.json_encode({
    source = source,
    compiler = "cg141",
    options = {
      userArguments = "-O2 -Wall",
      compilerOptions = { produceAst = false, produceOptInfo = false },
      filters = { binary = false, execute = false, labels = true, directives = true, commentOnly = true, trim = true }
    }
  })
  
  local tmp_json = vim.fn.tempname() .. ".json"
  vim.fn.writefile({json_payload}, tmp_json)
  
  vim.notify("Querying Compiler Explorer (Godbolt)...", vim.log.levels.INFO)
  
  local cmd = string.format("curl -s -H 'Content-Type: application/json' -H 'Accept: application/json' -X POST -d @%s https://godbolt.org/api/compiler/cg141/compile", vim.fn.shellescape(tmp_json))
  
  local output = vim.fn.system(cmd)
  
  local ok, response = pcall(vim.fn.json_decode, output)
  if not ok or not response or not response.asm then
    vim.notify("Godbolt API request failed.", vim.log.levels.ERROR)
    return
  end
  
  local asm_lines = {}
  for _, asm_obj in ipairs(response.asm) do
    table.insert(asm_lines, asm_obj.text)
  end
  
  vim.cmd("vnew")
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, asm_lines)
  vim.cmd("setlocal filetype=asm")
  vim.cmd("setlocal readonly")
end

return M
