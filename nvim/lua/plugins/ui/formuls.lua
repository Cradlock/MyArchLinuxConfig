return {
  "jbyuki/nabla.nvim",
  keys = {
    {
      "<leader>np",
      function()
        require("nabla").popup()
      end,
      desc = "Nabla: показать формулу во всплывающем окне",
    },
    {
      "<leader>nr",
      function()
        require("nabla").toggle_virt({ autogen = true })
      end,
      desc = "Nabla: Вкл/выкл рендер формул",
    },
  },
  config = function()
    vim.opt.conceallevel = 2
    
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "tex", "markdown" },
      callback = function()
        require("nabla").enable_virt({ autogen = true })
      end,
    })
  end,
}
