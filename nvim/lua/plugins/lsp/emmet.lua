return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      emmet_ls = {
        filetypes = { "html", "typescriptreact", "javascriptreact", "css", "sass", "scss" },
        init_options = {
          html = {
            options = {
              ["jsx.enabled"] = true,
            },
          },
        },
      },
    },
  },
}
