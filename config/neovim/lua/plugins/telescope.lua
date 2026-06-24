vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'telescope-fzf-native.nvim' and (kind == 'update' or kind == 'install') then
      if not ev.data.active then vim.cmd.packadd('telescope-fzf-native.nvim') end
      vim.fn.jobstart({ 'make' }, { cwd = ev.data.spec.path })
    end
  end,
})

vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  'https://github.com/nvim-telescope/telescope-live-grep-args.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
})

local telescope = require('telescope')
local builtin = require('telescope.builtin')
local actions = require('telescope.actions')
local lga_actions = require('telescope-live-grep-args.actions')

telescope.setup({
  defaults = {
    path_display = { 'smart' },
    mappings = {
      i = {
        ['<C-k>'] = actions.move_selection_previous,
        ['<C-j>'] = actions.move_selection_next,
        ['<C-q>'] = actions.send_selected_to_qflist + actions.open_qflist,
        ['<esc>'] = actions.close,
      },
    },
  },
  extensions = {
    live_grep_args = {
      auto_quoting = true,
      mappings = {
        i = {
          ['<C-k>'] = lga_actions.quote_prompt(),
          ['<C-i>'] = lga_actions.quote_prompt({ postfix = ' --iglob ' }),
        },
      },
    },
  },
})

telescope.load_extension('fzf')
telescope.load_extension('live_grep_args')

local map = vim.keymap.set
map('n', '<leader>ff', function() builtin.find_files({ hidden = true }) end, { silent = true, desc = 'Find files' })
map('n', '<leader>fa', telescope.extensions.live_grep_args.live_grep_args, { silent = true, desc = 'Live grep' })
map('n', '<leader>fs', builtin.grep_string, { silent = true, desc = 'Grep string under cursor' })
map('n', '<leader>fb', builtin.oldfiles, { silent = true, desc = 'Recent files' })
map('n', '<leader>fh', builtin.help_tags, { silent = true, desc = 'Help tags' })
map('n', '<leader>fk', builtin.keymaps, { silent = true, desc = 'Keymaps' })
map('n', ';', function() builtin.buffers({ sort_lastused = true, sort_mru = true }) end, { silent = true, desc = 'Buffers' })
