vim.pack.add({
  'https://github.com/stevearc/conform.nvim',
})

require('conform').setup({
  formatters_by_ft = {
    javascript = { 'prettier' },
    typescript = { 'prettier' },
    javascriptreact = { 'prettier' },
    typescriptreact = { 'prettier' },
    svelte = { 'prettier' },
    css = { 'prettier' },
    html = { 'prettier' },
    json = { 'prettier' },
    yaml = { 'prettier' },
    markdown = { 'prettier' },
    graphql = { 'prettier' },
    liquid = { 'prettier' },
    lua = { 'stylua' },
    python = { 'ruff_format', 'ruff_fix' },
  },
  format_on_save = {
    lsp_fallback = true,
    async = false,
    timeout_ms = 1000,
  },
})

vim.keymap.set({ 'n', 'v' }, '<leader>lf', function()
  require('conform').format({ lsp_fallback = true, async = false, timeout_ms = 1000 })
end, { desc = 'Format file or range' })
