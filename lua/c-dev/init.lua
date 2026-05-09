local M = {}

M.config = {
  compiler = "gcc",
  default_flags = "-Wall -Wextra -g",
  valgrind_flags = "--leak-check=full --show-leak-kinds=all --track-origins=yes",
  build_dir = "build",
  auto_format = true,
  format_cmd = "clang-format -i",
}

function M.setup(user_config)
  M.config = vim.tbl_deep_extend("force", M.config, user_config or {})
end

return M
