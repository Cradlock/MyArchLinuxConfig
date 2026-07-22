------------- Комбинации клавиш -------------




-- Выход из терминала в t моде
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])


-- Перемещение курсора
vim.keymap.set("i", "<C-Left>","<C-o>b")
vim.keymap.set("i", "<C-Right>","<C-o>w")

-- Открытие терминала 
vim.keymap.set("n","t",":bel sp | terminal<CR>")




