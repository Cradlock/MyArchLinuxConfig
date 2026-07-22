return {
  "folke/trouble.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {},
  config = function()
    require("trouble").setup()
    -- Открыть панель ошибок проекта на <leader>xx
    vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>")
  end
}
