----------------- Автоматические действи при каких либо событиях --------------

local save_fold = vim.api.nvim_create_augroup("PersistentFolds", { clear = true })

-- Сохранять при закрытии буфера или выходе
vim.api.nvim_create_autocmd("BufWinLeave", {
  group = save_fold,
  pattern = "*.*",
  command = "silent! mkview",
})

-- Загружать при открытии
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = save_fold,
  pattern = "*.*",
  command = "silent! loadview",
})






