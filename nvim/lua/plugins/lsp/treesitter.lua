return {
{
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate", -- Автоматически обновляет парсеры при установке
  config = function()
    local configs = require("nvim-treesitter.config")

    configs.setup({
      -- Список языков, которые установятся сразу
      ensure_installed = {
          "c", "cpp", "lua", "vim", "vimdoc", "query",
          "javascript", "typescript", "tsx", "html",
          "css", "json", "python", "java", "svelte", "markdown", "markdown_inline"
      },

      -- Установка парсеров синхронно (только для ensure_installed)
      sync_install = false,

      -- Автоматическая установка парсера, когда открываешь новый тип файла
      auto_install = true,

      highlight = {
        enable = true, -- ГЛАВНОЕ: включает крутую подсветку
        additional_vim_regex_highlighting = false,
      },
      -- Умное выделение блоков (визуальный режим)
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<Enter>",      -- Enter начинает выделение узла
          node_incremental = "<Enter>",   -- Enter расширяет выделение (слово -> блок -> функция)
          node_decremental = "<BS>",     -- Backspace уменьшает выделение
        },
      },

      -- Умные отступы на основе дерева разбора
      indent = { enable = true },
    })
  end,
},
}
