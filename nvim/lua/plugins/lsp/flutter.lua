return {
  'akinsho/flutter-tools.nvim',
  lazy = false,
  dependencies = {
    'nvim-lua/plenary.nvim',
    'hrsh7th/nvim-cmp', -- Если используете автодополнение
  },
  config = function()
    
    require('nvim-treesitter.install').compilers = { "gcc" }
    

    require("flutter-tools").setup({
      

      -- Здесь можно оставить пустым, плагин сам настроит dartls под капотом
      lsp = {
        color_render = true, -- Отображает цвета UI прямо в коде
        on_attach = function(client, bufnr)
          -- Тут ваши стандартные горячие клавиши для LSP (например, gd для перехода к дефиниции)
        end,
      }
    })
  end,
}
