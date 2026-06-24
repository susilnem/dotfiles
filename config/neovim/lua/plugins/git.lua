vim.pack.add({
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/akinsho/git-conflict.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/kdheepak/lazygit.nvim',
  'https://github.com/sindrets/diffview.nvim',
  'https://github.com/tpope/vim-fugitive',
})

require('gitsigns').setup({
  signs = {
    add = { text = '+' },
    change = { text = '~' },
    delete = { text = '_' },
    topdelete = { text = '‾' },
    changedelete = { text = '~' },
  },
  signcolumn = true,
  numhl = true,
  current_line_blame = false,
  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns
    local function map(mode, l, r, desc)
      vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc, silent = true })
    end

    map('n', ']h', gs.next_hunk, 'Next hunk')
    map('n', '[h', gs.prev_hunk, 'Prev hunk')
    map('n', '<leader>hs', gs.stage_hunk, 'Stage hunk')
    map('v', '<leader>hs', function() gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, 'Stage hunk')
    map('n', '<leader>hr', gs.reset_hunk, 'Reset hunk')
    map('v', '<leader>hr', function() gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, 'Reset hunk')
    map('n', '<leader>hS', gs.stage_buffer, 'Stage buffer')
    map('n', '<leader>hR', gs.reset_buffer, 'Reset buffer')
    map('n', '<leader>hu', gs.undo_stage_hunk, 'Undo stage hunk')
    map('n', '<leader>hp', gs.preview_hunk, 'Preview hunk')
    map('n', '<leader>hb', function() gs.blame_line({ full = true }) end, 'Blame line')
    map('n', '<leader>hB', gs.toggle_current_line_blame, 'Toggle line blame')
    map('n', '<leader>hd', gs.diffthis, 'Diff this')
    map('n', '<leader>hD', function() gs.diffthis('~') end, 'Diff this ~')
    map({ 'o', 'x' }, 'ih', ':<C-U>Gitsigns select_hunk<CR>', 'Select hunk')
  end,
})

require('git-conflict').setup()

vim.keymap.set('n', '<leader>lg', '<cmd>LazyGit<CR>', { desc = 'Open LazyGit' })
vim.keymap.set('n', '<leader>gB', '<cmd>G blame<CR>', { desc = 'Git blame' })
