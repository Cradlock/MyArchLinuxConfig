return {
  'stevearc/aerial.nvim',
  opts = {},
  -- Опционально: вешаем на горячую клавишу <leader>o (Outline)
  config = function()
    require('aerial').setup()
    vim.keymap.set('n', '<leader>o', '<cmd>AerialToggle!<CR>')
  end
}
