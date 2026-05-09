# c-dev.nvim

A comprehensive Neovim plugin for C development. Compile, debug, profile, analyze and document C projects.

## Install with silzy.nvim

```lua
use { "SilpofGames/c-dev.nvim",
  config = function()
    require("c-dev").setup({
      compiler      = "gcc",
      default_flags = "-Wall -Wextra -g",
      auto_format   = true,
      build_dir     = "build",
    })
  end,
}
use { "neovim/nvim-lspconfig",
  requires = {
    "hrsh7th/nvim-cmp", "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer", "hrsh7th/cmp-path",
    "L3MON4D3/LuaSnip", "saadparwaiz1/cmp_luasnip",
  },
  config = function()
    require("lspconfig").clangd.setup({
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
      cmd = { "clangd", "--background-index", "--clang-tidy",
              "--completion-style=detailed", "--fallback-style=llvm" },
    })
  end,
}
```

## Commands

| Command | Description |
|---------|-------------|
| `:CInitProject` | Create `src/`, `include/`, `build/`, `Makefile`, `main.c` |
| `:CCompile` | Compile with gcc or run `make` |
| `:CRun` | Run the compiled executable |
| `:CCompileAndRun` | Compile then run |
| `:CMakeInit` | Generate `CMakeLists.txt` |
| `:CMakeBuild` | Build with CMake |
| `:CFormat` | Format with `clang-format` |
| `:CSwitchHeader` | Toggle between `.c` and `.h` |
| `:CAddHeaderGuard` | Add `#ifndef` guard to header |
| `:CViewAsm` | View assembly output |
| `:CExpandMacro` | Expand macros with `gcc -E` |
| `:CValgrind` | Run with Valgrind memory checker |
| `:CCppcheck` | Static analysis with `cppcheck` |
| `:CCoverage` | Coverage report with `gcov` |
| `:CProfile` | Profile with `gprof` |
| `:CDebug` | Start DAP debug session |
| `:CGdbTui` | Open GDB TUI debugger |
| `:CGodbolt` | Query Compiler Explorer API |
| `:CObjDump` | Disassemble binary with `objdump` |
| `:CHexDump` | Hex dump with `xxd` |
| `:CDoxygen` | Insert Doxygen comment block |
| `:CIncludeGraph` | Generate include dependency graph |

## Config options

```lua
require("c-dev").setup({
  compiler       = "gcc",
  default_flags  = "-Wall -Wextra -g",
  valgrind_flags = "--leak-check=full --show-leak-kinds=all --track-origins=yes",
  build_dir      = "build",
  auto_format    = true,
  format_cmd     = "clang-format -i",
})
```

## Requirements

- `gcc` / `clang`
- `clangd` LSP
- Optional: `valgrind`, `gprof`, `gcov`, `cppcheck`, `gdb`, `doxygen`
