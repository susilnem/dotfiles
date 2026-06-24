local map = vim.keymap.set

-- Wrap-aware j/k
map('', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map('', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Escape
map('i', 'jk', '<Esc>', { noremap = true, silent = true })

-- Clear search highlights
map('n', '<leader><space>', ':nohlsearch<CR>', { silent = true })

-- Open init.lua
map('n', '<leader>e', ':e $MYVIMRC<CR>', { silent = true })

-- Delete buffer without closing split
map('n', '<leader>q', ':bp|bd #<CR>', { silent = true })

-- Replace word/WORD under cursor with register 0
map('n', '<leader>p', '"_ciw<C-r>0<Esc>', { silent = true, desc = 'Replace word with clipboard' })
map('n', '<leader>P', '"_ciW<C-r>0<Esc>', { silent = true, desc = 'Replace WORD with clipboard' })

-- Trim whitespace
map('n', '<leader>cl', ':TrimWhitespace<CR>', { silent = true })

-- Window navigation
map('n', '<C-H>', '<C-W><C-H>', { silent = true })
map('n', '<C-J>', '<C-W><C-J>', { silent = true })
map('n', '<C-K>', '<C-W><C-K>', { silent = true })
map('n', '<C-L>', '<C-W><C-L>', { silent = true })

-- Resize splits
map('n', '<C-W>,', ':vertical resize -10<CR>', { noremap = true, silent = true })
map('n', '<C-W>.', ':vertical resize +10<CR>', { noremap = true, silent = true })

-- Window splits
map('n', '<leader>sv', '<C-w>v', { desc = 'Split vertical' })
map('n', '<leader>sh', '<C-w>s', { desc = 'Split horizontal' })
map('n', '<leader>se', '<C-w>=', { desc = 'Equal splits' })
map('n', '<leader>sx', '<cmd>close<CR>', { desc = 'Close split' })

-- Fold toggle (Space is free since leader is comma)
map('n', '<Space>', 'za', { silent = true })

-- Go to file under cursor
map('n', '<leader>gf', ':e <cfile><CR>', { silent = true })

-- Run current buffer as bash
map('n', '<leader>rrr', ':%!bash<CR>', { noremap = true })
