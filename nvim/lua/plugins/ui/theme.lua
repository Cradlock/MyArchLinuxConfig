return {
  "folke/tokyonight.nvim",
  lazy = false,    -- тема должна грузиться сразу
  priority = 1000, -- чтобы тема загрузилась раньше остальных плагинов
  config = function()
    -- Сначала вызываем setup (если нужны кастомные настройки)
    require("tokyonight").setup({
      style = "night",     -- варианты: storm, moon, night, day
      transparent = true,  -- включить прозрачный фон?
      terminal_colors = true,
    })

    -- Затем применяем саму тему
    vim.cmd([[colorscheme tokyonight]])
  end,
}


