return {
  {
    'akinsho/bufferline.nvim',
    version = "*",
    dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
      require("bufferline").setup({
        options = {
          offsets = {
            {
              filetype = "nvim-tree",
              text = "File Explorer",
              highlight = "Directory",
              separator = true -- Это создаст четкую границу над деревом
            }
          },
          separator_style = "thin", -- Красивые скошенные углы вкладок
        }
      })

      -- Настройки горячих клавиш
        vim.keymap.set("n", "<C-L>", ":bnext<CR>", { desc = "Следующая вкладка" })
        vim.keymap.set("n", "<C-H>", ":bprevious<CR>", { desc = "Предыдущая вкладка" })

        vim.keymap.set('n', '<C-X>', ':Bdelete<CR>', { desc = 'Закрыть текущий буфер' })
    end
    }
}
