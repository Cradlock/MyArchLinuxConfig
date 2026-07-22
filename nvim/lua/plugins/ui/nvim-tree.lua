return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        local function my_attach(bufnr)
            local api = require("nvim-tree.api")
            local function opts(desc)
                return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
            end

            api.config.mappings.default_on_attach(bufnr)

            -- Кастомный vsp при нажатии 'v'
            vim.keymap.set("n", "v", api.node.open.vertical, opts("Vertical Split"))
            -- 's' для горизонтального сплита
            vim.keymap.set("n", "s", api.node.open.horizontal, opts("Horizontal Split"))

        end 

        require("nvim-tree").setup({
            on_attach = my_attach,

            actions = {
                open_file = {
                    quit_on_open = false
                }
            },
            -- 1. Настройка видимости
            filters = {
                dotfiles = false,   -- НЕ фильтровать файлы на точку (показывать их)
                custom = {},        -- здесь можно скрыть что-то конкретное, если надо
            },
            git = {
                enable = true,
                ignore = false,     -- ПОКАЗЫВАТЬ файлы, даже если они в .gitignore
                timeout = 3000
            },
            -- 2. Внешний вид
            renderer = {
                icons = {
                    show = {
                        git = true,     -- показывать статус git (изменен, добавлен)
                    },
                },
            },
            view = {
                width = 35,
                side = "left",
            },
        })

      -- Горячая клавиша для открытия
      vim.keymap.set('n', '<C-Tab>', ':NvimTreeToggle<CR>', { desc = 'Toggle NvimTree' })
    end,
  },
}


