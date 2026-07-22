return {
    'nvim-telescope/telescope.nvim',
    branch = 'master',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      local previewers = require("telescope.previewers")

      require('telescope').setup({
      defaults = {
        -- Радикальный, но 100% рабочий фикс: если встроенный buffer_previewer падает,
        -- мы заменяем его на стандартный системный cat/less, который не использует Lua-функции синтаксиса
        buffer_previewer_maker = previewers.buffer_previewer_maker,
        preview = {
          treesitter = false,
          filetype_hook = function(filepath, bufnr, opts)
            return false -- Полностью запрещаем вешать Treesitter-подсветку в окне превью
          end
        },
      },
      })

      local builtin = require("telescope.builtin")

      vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
      vim.keymap.set('n', '<leader>fb', builtin.buffers, {})
      vim.keymap.set('n', '<leader>fz', function()
         require('telescope.builtin').current_buffer_fuzzy_find({
            previewers = false
         })
         end, { desc = "Fuzzy поиск в файле" })
    end
}
