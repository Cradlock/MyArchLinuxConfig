return {
  "neovim/nvim-lspconfig",
  pin = true,
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "j-hui/fidget.nvim",
  },
  config = function()
    require("mason").setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
        }
      }
    })

    -- Регистрируем Ada ДО mason-lspconfig.setup, под правильным именем
    vim.lsp.config('ada_language_server', {
      cmd = { 'ada_language_server' },
      filetypes = { 'ada' },
      root_markers = { '*.gpr', '.git' },
      settings = {
        ada = {}
      }
    })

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
        "emmet_ls",
        "kotlin_language_server",
        "ada_language_server",
      },
      automatic_enable = true,
    })

    require("fidget").setup({})
  end,
}
