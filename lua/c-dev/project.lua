local M = {}

function M.init_project()
  local dir = vim.fn.getcwd()
  
  -- Create directories
  vim.fn.mkdir(dir .. "/src", "p")
  vim.fn.mkdir(dir .. "/include", "p")
  vim.fn.mkdir(dir .. "/build", "p")
  
  -- Create Makefile
  local makefile_path = dir .. "/Makefile"
  if vim.fn.filereadable(makefile_path) == 0 then
    local content = {
      "CC = gcc",
      "CFLAGS = -Wall -Wextra -g -Iinclude",
      "SRC_DIR = src",
      "BUILD_DIR = build",
      "",
      "SRCS = $(wildcard $(SRC_DIR)/*.c)",
      "OBJS = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SRCS))",
      "TARGET = $(BUILD_DIR)/app",
      "",
      "all: $(TARGET)",
      "",
      "$(TARGET): $(OBJS)",
      "\t$(CC) $(CFLAGS) -o $@ $^",
      "",
      "$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c",
      "\t$(CC) $(CFLAGS) -c $< -o $@",
      "",
      "clean:",
      "\trm -rf $(BUILD_DIR)/*",
      "",
      ".PHONY: all clean"
    }
    vim.fn.writefile(content, makefile_path)
  end
  
  -- Create main.c
  local main_path = dir .. "/src/main.c"
  if vim.fn.filereadable(main_path) == 0 then
    local content = {
      "#include <stdio.h>",
      "",
      "int main() {",
      '    printf("Hello, World!\\n");',
      "    return 0;",
      "}"
    }
    vim.fn.writefile(content, main_path)
  end
  
  vim.notify("C project initialized!", vim.log.levels.INFO)
end

return M
