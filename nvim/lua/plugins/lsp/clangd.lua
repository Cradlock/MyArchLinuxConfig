return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      clangd = {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=never",
          "--query-driver=*gcc*,*g++*,*clang*",
        },
        root_dir = function(...)
          return require('lspconfig.util').root_pattern("CMakeLists.txt", "compile_commands.json", ".git")(...)
        end,
      },
    },
  },
}
