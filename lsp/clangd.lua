return {
  cmd = { 
    "clangd", 
    "--background-index", 
    "--clang-tidy", 
    "--header-insertion=iwyu",
    "--completion-style=detailed"
  },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  root_markers = { ".git", "compile_commands.json", "compile_flags.txt" },
  init_options = {
    fallbackFlags = { "-std=c++20" },
  },
}

