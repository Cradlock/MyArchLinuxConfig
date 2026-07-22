return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "j-hui/fidget.nvim",
  },
  config = function()
    -- 1. Инициализируем сам Mason
    require("mason").setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
        }
      }
    })
    -- 2. Инициализируем мост mason-lspconfig
    require("mason-lspconfig").setup({
      ensure_installed = {
        "clangd",
        "lua_ls",
        "pyright",
        "vtsls",
        "html",
        "cssls",
        "jsonls",
        "svelte",
        "jdtls",
        "gradle_ls",
        "rust_analyzer",
        "emmet_ls"
      },
      automatic_installation = true,
      handlers = {
        function(server_name)
          require("lspconfig")[server_name].setup({})
        end,
      }
    })

    require("fidget").setup({})
  end,
}


