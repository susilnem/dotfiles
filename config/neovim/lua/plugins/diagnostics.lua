vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/folke/trouble.nvim',
  'https://github.com/folke/todo-comments.nvim',
})

require('trouble').setup({ focus = true })
require('todo-comments').setup()

local map = vim.keymap.set
map('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<CR>', { desc = 'Workspace diagnostics' })
map('n', '<leader>xd', '<cmd>Trouble diagnostics toggle filter.buf=0<CR>', { desc = 'Buffer diagnostics' })
map('n', '<leader>xq', '<cmd>Trouble quickfix toggle<CR>', { desc = 'Quickfix list' })
map('n', '<leader>xl', '<cmd>Trouble loclist toggle<CR>', { desc = 'Location list' })
map('n', '<leader>xs', '<cmd>Trouble symbols toggle<CR>', { desc = 'Symbols' })
map('n', '<leader>xt', '<cmd>Trouble todo toggle<CR>', { desc = 'TODOs' })
map('n', 'gR', '<cmd>Trouble lsp_references toggle<CR>', { desc = 'LSP references (trouble)' })
map('n', '[t', function() require('trouble').prev({ skip_groups = true, jump = true }) end, { desc = 'Prev trouble' })
map('n', ']t', function() require('trouble').next({ skip_groups = true, jump = true }) end, { desc = 'Next trouble' })
