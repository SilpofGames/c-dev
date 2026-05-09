if vim.g.loaded_c_dev == 1 then
  return
end
vim.g.loaded_c_dev = 1

vim.api.nvim_create_user_command("CCompile", function()
  require("c-dev.compiler").compile()
end, {})

vim.api.nvim_create_user_command("CRun", function()
  require("c-dev.compiler").run()
end, {})

vim.api.nvim_create_user_command("CCompileAndRun", function()
  require("c-dev.compiler").compile_and_run()
end, {})

vim.api.nvim_create_user_command("CInitProject", function()
  require("c-dev.project").init_project()
end, {})

vim.api.nvim_create_user_command("CValgrind", function()
  require("c-dev.valgrind").run_valgrind()
end, {})

vim.api.nvim_create_user_command("CSwitchHeader", function()
  require("c-dev.utils").switch_header_source()
end, {})

vim.api.nvim_create_user_command("CFormat", function()
  require("c-dev.utils").format_file()
end, {})

vim.api.nvim_create_user_command("CMakeInit", function()
  require("c-dev.cmake").init()
end, {})

vim.api.nvim_create_user_command("CMakeBuild", function()
  require("c-dev.cmake").build()
end, {})

vim.api.nvim_create_user_command("CCppcheck", function()
  require("c-dev.analysis").run_cppcheck()
end, {})

vim.api.nvim_create_user_command("CDoxygen", function()
  require("c-dev.doxygen").generate_doxygen()
end, {})

vim.api.nvim_create_user_command("CAddHeaderGuard", function()
  require("c-dev.utils").add_header_guard()
end, {})

vim.api.nvim_create_user_command("CViewAsm", function()
  require("c-dev.assembly").view_assembly()
end, {})

vim.api.nvim_create_user_command("CExpandMacro", function()
  require("c-dev.macro").expand_macro()
end, {})

vim.api.nvim_create_user_command("CCoverage", function()
  require("c-dev.coverage").run_coverage()
end, {})

vim.api.nvim_create_user_command("CDebug", function()
  require("c-dev.debugger").start_debug()
end, {})

vim.api.nvim_create_user_command("CGodbolt", function()
  require("c-dev.godbolt").run_godbolt()
end, {})

vim.api.nvim_create_user_command("CObjDump", function()
  require("c-dev.binary").objdump()
end, {})

vim.api.nvim_create_user_command("CHexDump", function()
  require("c-dev.binary").hexdump()
end, {})

vim.api.nvim_create_user_command("CProfile", function()
  require("c-dev.profiler").run_profiler()
end, {})

vim.api.nvim_create_user_command("CGdbTui", function()
  require("c-dev.gdb_tui").start_gdb_tui()
end, {})

vim.api.nvim_create_user_command("CIncludeGraph", function()
  require("c-dev.includes").generate_graph()
end, {})
