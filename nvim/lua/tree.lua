vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.pack.add({
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-tree/nvim-tree.lua'
})

require('nvim-tree').setup()

vim.api.nvim_set_keymap('n', '`', ':NvimTreeToggle<CR>', { noremap = true, silent = true })
