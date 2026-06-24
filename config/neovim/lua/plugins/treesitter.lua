vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and (kind == 'update' or kind == 'install') then
      if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
      vim.cmd('TSUpdate')
    end
  end,
})

vim.pack.add({
  'https://github.com/windwp/nvim-ts-autotag',
  'https://github.com/andymass/vim-matchup',
  'https://github.com/nvim-treesitter/nvim-treesitter-context',
  'https://github.com/nvim-treesitter/nvim-treesitter',
})

require('nvim-treesitter.configs').setup({
  highlight = { enable = true },
  indent = { enable = true },
  autotag = { enable = true },
  matchup = { enable = true },
  ensure_installed = {
    'bash', 'c', 'css', 'dockerfile', 'gitignore', 'go', 'graphql',
    'hcl', 'html', 'javascript', 'json', 'lua', 'markdown', 'markdown_inline',
    'python', 'query', 'regex', 'rust', 'svelte', 'terraform', 'toml',
    'tsx', 'typescript', 'vim', 'vimdoc', 'yaml',
  },
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = '<C-space>',
      node_incremental = '<C-space>',
      scope_incremental = false,
      node_decremental = '<bs>',
    },
  },
})

require('treesitter-context').setup({
  max_lines = 3,
  min_window_height = 20,
})
