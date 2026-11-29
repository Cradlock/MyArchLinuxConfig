
------ Настройка Lazy 

-- Предустановка
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    'git', 'clone', '--depth', '1', 'https://github.com/folke/lazy.nvim.git', lazypath
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = {
        { import = "plugins.ui" },
        { import = "plugins.code" },
        { import = "plugins.lsp" }
    },

    checker = { enabled = true },
    build = {
      timeout = 5000000
    }

})
