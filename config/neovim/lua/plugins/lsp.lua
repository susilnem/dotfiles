vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'mason' and (kind == 'update' or kind == 'install') then
      if not ev.data.active then vim.cmd.packadd('mason') end
      vim.cmd('MasonUpdate')
    end
  end,
})

local servers = {
  'bashls',
  'docker_compose_language_service',
  'dockerls',
  'eslint',
  'graphql',
  'harper_ls',
  'html',
  'jsonls',
  'lua_ls',
  'pyright',
  'ruff',
  'sqlls',
  'stylelint_lsp',
  'terraformls',
  'tflint',
  'ts_ls',
  'yamlls',
}

vim.pack.add({
  'https://github.com/williamboman/mason.nvim',
  'https://github.com/williamboman/mason-lspconfig.nvim',
  'https://github.com/neovim/nvim-lspconfig',
})

require('mason').setup({
  ui = {
    icons = {
      package_installed = '✓',
      package_pending = '➜',
      package_uninstalled = '✗',
    },
  },
})

require('mason-lspconfig').setup({
  ensure_installed = servers,
})

local lspconfig = require('lspconfig')
local mason_lspconfig = require('mason-lspconfig')
-- completion.lua loads blink.cmp before this file runs
local capabilities = require('blink.cmp').get_lsp_capabilities()

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    local opts = { buffer = ev.buf, silent = true }
    local map = vim.keymap.set

    map('n', 'gd', '<cmd>Telescope lsp_definitions<CR>', vim.tbl_extend('force', opts, { desc = 'Go to definition' }))
    map('n', 'gD', vim.lsp.buf.declaration, vim.tbl_extend('force', opts, { desc = 'Go to declaration' }))
    map('n', 'gt', '<cmd>Telescope lsp_type_definitions<CR>', vim.tbl_extend('force', opts, { desc = 'Go to type definition' }))
    map('n', 'gi', '<cmd>Telescope lsp_implementations<CR>', vim.tbl_extend('force', opts, { desc = 'Go to implementation' }))
    map('n', 'gr', '<cmd>Telescope lsp_references<CR>', vim.tbl_extend('force', opts, { desc = 'Show references' }))
    map('n', 'K', vim.lsp.buf.hover, vim.tbl_extend('force', opts, { desc = 'Hover docs' }))
    map('n', '<C-k>', vim.lsp.buf.signature_help, vim.tbl_extend('force', opts, { desc = 'Signature help' }))
    map('n', '[d', vim.diagnostic.goto_prev, vim.tbl_extend('force', opts, { desc = 'Prev diagnostic' }))
    map('n', ']d', vim.diagnostic.goto_next, vim.tbl_extend('force', opts, { desc = 'Next diagnostic' }))
    map('n', '<leader>ld', vim.diagnostic.open_float, vim.tbl_extend('force', opts, { desc = 'Line diagnostics' }))
    map('n', '<leader>ll', vim.diagnostic.setloclist, vim.tbl_extend('force', opts, { desc = 'Diagnostics loclist' }))
    map('n', '<leader>lr', vim.lsp.buf.rename, vim.tbl_extend('force', opts, { desc = 'Rename symbol' }))
    map({ 'n', 'v' }, '<leader>lc', vim.lsp.buf.code_action, vim.tbl_extend('force', opts, { desc = 'Code action' }))
    map('n', '<leader>lf', function() vim.lsp.buf.format({ async = true }) end, vim.tbl_extend('force', opts, { desc = 'Format buffer' }))
    map('n', '<leader>rs', '<cmd>LspRestart<CR>', vim.tbl_extend('force', opts, { desc = 'Restart LSP' }))
  end,
})

local signs = { Error = ' ', Warn = ' ', Hint = '󰠠 ', Info = ' ' }
for type, icon in pairs(signs) do
  local hl = 'DiagnosticSign' .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = '' })
end

mason_lspconfig.setup_handlers({
  function(server_name)
    lspconfig[server_name].setup({ capabilities = capabilities })
  end,

  ['pyright'] = function()
    lspconfig.pyright.setup({
      capabilities = capabilities,
      settings = {
        pyright = { disableOrganizeImports = true },
        python = { analysis = { ignore = { '*' } } },
      },
    })
  end,

  ['ruff'] = function()
    lspconfig.ruff.setup({
      capabilities = capabilities,
      on_attach = function(client)
        client.server_capabilities.hoverProvider = false
      end,
    })
  end,

  ['lua_ls'] = function()
    lspconfig.lua_ls.setup({
      capabilities = capabilities,
      settings = {
        Lua = {
          diagnostics = { globals = { 'vim' } },
          completion = { callSnippet = 'Replace' },
        },
      },
    })
  end,

  ['graphql'] = function()
    lspconfig.graphql.setup({
      capabilities = capabilities,
      filetypes = { 'graphql', 'gql', 'svelte', 'typescriptreact', 'javascriptreact' },
    })
  end,

  ['stylelint_lsp'] = function()
    lspconfig.stylelint_lsp.setup({
      capabilities = capabilities,
      filetypes = { 'css', 'less', 'scss', 'sugarss', 'vue', 'wxss' },
    })
  end,

  ['eslint'] = function()
    lspconfig.eslint.setup({
      capabilities = capabilities,
      on_attach = function(_, bufnr)
        vim.api.nvim_create_autocmd('BufWritePre', {
          buffer = bufnr,
          command = 'EslintFixAll',
        })
      end,
    })
  end,
})
