vim.pack.add({
  'https://github.com/rose-pine/neovim'
})

require('rose-pine').setup({
  highlight_groups = {
    Comment = { italic = true }
  },
  styles = {
    transparency = true,
  },
})

vim.cmd.colorscheme('rose-pine-moon')

