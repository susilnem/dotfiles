vim.pack.add({
  'https://github.com/stevearc/oil.nvim',
})

require('oil').setup({
  view_options = {
    show_hidden = true,
  },
  float = {
    padding = 2,
    max_width = 80,
    max_height = 30,
  },
  keymaps = {
    ['<C-h>'] = false,
    ['<C-l>'] = false,
  },
})

vim.keymap.set('n', '-', '<cmd>Oil<CR>', { silent = true, desc = 'Open file explorer' })
vim.keymap.set('n', '<leader><tab>', '<cmd>Oil --float<CR>', { silent = true, desc = 'Open file explorer (float)' })
