# Thanks, Mairo!
vim.keymap.set('n', '<leader>rr', [[:%s///gc<Left><Left><Left><Left>]], {
  desc = 'Find and Replace',
})
vim.keymap.set('n', '<leader>rw', [[:%s/<C-r><C-w>//gc<Left><Left><Left>]], {
  desc = 'Replace word under cursor',
})
