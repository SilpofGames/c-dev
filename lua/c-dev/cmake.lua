local M = {}

function M.init()
  local dir = vim.fn.getcwd()
  local project_name = vim.fn.fnamemodify(dir, ":t")
  
  local cmake_path = dir .. "/CMakeLists.txt"
  if vim.fn.filereadable(cmake_path) == 0 then
    local content = {
      "cmake_minimum_required(VERSION 3.10)",
      "project(" .. project_name .. " VERSION 1.0)",
      "",
      "set(CMAKE_C_STANDARD 11)",
      "set(CMAKE_C_STANDARD_REQUIRED True)",
      "",
      "add_executable(${PROJECT_NAME} src/main.c)",
      "target_include_directories(${PROJECT_NAME} PRIVATE include)"
    }
    vim.fn.writefile(content, cmake_path)
    
    -- Also create src and include dirs just in case
    vim.fn.mkdir(dir .. "/src", "p")
    vim.fn.mkdir(dir .. "/include", "p")
    
    local main_path = dir .. "/src/main.c"
    if vim.fn.filereadable(main_path) == 0 then
      local main_content = {
        "#include <stdio.h>",
        "",
        "int main() {",
        '    printf("Hello from CMake!\\n");',
        "    return 0;",
        "}"
      }
      vim.fn.writefile(main_content, main_path)
    end
    
    vim.notify("CMake project initialized!", vim.log.levels.INFO)
  else
    vim.notify("CMakeLists.txt already exists.", vim.log.levels.WARN)
  end
end

function M.build()
  local dir = vim.fn.getcwd()
  local cmake_path = dir .. "/CMakeLists.txt"
  
  if vim.fn.filereadable(cmake_path) == 0 then
    vim.notify("No CMakeLists.txt found.", vim.log.levels.ERROR)
    return
  end
  
  vim.notify("Running CMake config...", vim.log.levels.INFO)
  local config_out = vim.fn.system("cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON")
  if vim.v.shell_error ~= 0 then
    vim.notify("CMake config failed:\n" .. config_out, vim.log.levels.ERROR)
    return
  end
  
  vim.notify("Running CMake build...", vim.log.levels.INFO)
  vim.cmd("split | terminal cmake --build build")
  vim.cmd("startinsert")
end

return M
