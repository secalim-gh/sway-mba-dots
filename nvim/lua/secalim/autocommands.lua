vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*",
  callback = function()
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.bo.expandtab = false
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*.c",
  callback = function()
    vim.keymap.set("i", "-.", "->")
    vim.keymap.set("i", "-,", "->")
  end,
})
