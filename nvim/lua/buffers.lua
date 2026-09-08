vim.pack.add({
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/romgrk/barbar.nvim',
})

-- Keys
vim.keymap.set('n',
  '<tab>',
  '<cmd>BufferNext<cr>',
  { desc = 'Buffer Next' }
)
vim.keymap.set('n',
  '<s-tab>',
  '<cmd>BufferPrevious<cr>',
  { desc = 'Buffer Previous' }
)
vim.keymap.set('n',
  '<leader><leader>',
  '<cmd>b#<cr>',
  { desc = 'Buffer Last' }
)
vim.keymap.set('n',
  '<leader>w',
  '<cmd>BufferClose<cr>',
  { desc = 'Buffer Close' }
)

