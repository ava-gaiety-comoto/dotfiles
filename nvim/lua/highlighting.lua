vim.cmd('syntax enable')
vim.cmd('filetype plugin indent on')

vim.pack.add({
  'https://github.com/nvim-treesitter/nvim-treesitter',
})

-- require('nvim-treesitter').setup({
--   highlight = { enable = true },
--   indent = { enable = true }
-- })
require('nvim-treesitter').install {
  'zsh',
  'bash',
  'git_config',
  'git_rebase',
  'gitignore',
  'gitcommit',
  'markdown',
  'html',
  'json',
  'javascript',
  'erlang',
  'elixir',
  'eex',
  'heex'
}

-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = { '.exs' },
--   callback = function() vim.treesitter.start() end,
-- })
vim.api.nvim_create_autocmd('FileType', {
    pattern = {
      'zsh',
      'bash',
      'git_config',
      'git_rebase',
      'gitignore',
      'gitcommit',
      'markdown',
      'html',
      'json',
      'javascript',
      'erlang',
      'elixir',
      'eex',
      'heex'
    },
    callback = function()
        vim.treesitter.start()
    end,
})
