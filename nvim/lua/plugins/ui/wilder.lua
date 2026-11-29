-- lazy.nvim
return {
  'gelguy/wilder.nvim',
  config = function()
    local wilder = require('wilder')
    wilder.setup({ modes = { ':', '/', '?' } })

    -- Настраиваем внешний вид как в Fish (ghost text + автодополнение)
    wilder.set_option('renderer', wilder.renderer_mux({
      [':'] = wilder.popupmenu_renderer(
        wilder.popupmenu_border_theme({
          highlighter = wilder.basic_highlighter(),
          left = { ' '},
          right = { ' '},
          border = 'rounded', -- Закругленная рамка меню
        }),
        wilder.popupmenu_border_theme({
          use_devicons = 0
        })
      ),
    }))
  end,
}
