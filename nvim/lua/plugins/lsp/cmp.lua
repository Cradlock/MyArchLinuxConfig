return {
    "hrsh7th/nvim-cmp",
    dependencies = {
        "hrsh7th/cmp-nvim-lsp", -- Подсказки от LSP
        "hrsh7th/cmp-buffer",   -- Подсказки из текущего файла
        "hrsh7th/cmp-path",     -- Подсказки путей к файлам
        "L3MON4D3/LuaSnip",     -- Движок сниппетов
        "saadparwaiz1/cmp_luasnip",
    },
    config = function()
        require("luasnip.loaders.from_vscode").lazy_load({
            paths = { vim.fn.stdpath("config") .. "/snippets" }
        })

        local cmp = require("cmp")
        cmp.setup({
        snippet = {
            expand = function(args)
                require("luasnip").lsp_expand(args.body)
            end,
        },
        mapping = cmp.mapping.preset.insert({
            ["<C-b>"] = cmp.mapping.scroll_docs(-4),
            ["<C-f>"] = cmp.mapping.scroll_docs(4),
            ["<C-Space>"] = cmp.mapping.complete(), -- Вызвать меню принудительно
            ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter подтверждает выбор
            ["<Tab>"] = cmp.mapping.select_next_item(), -- Tab вниз по списку
            ["<S-Tab>"] = cmp.mapping.select_prev_item(), -- Shift+Tab вверх
        }),
        sources = cmp.config.sources({
            { name = "nvim_lsp" }, -- Самое важное: данные от LSP
            { name = "luasnip" },
        }, {
            { name = "buffer" },
        }),
        })
    end
}



















