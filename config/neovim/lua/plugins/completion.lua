vim.pack.add({
  'https://github.com/giuxtaposition/blink-cmp-copilot',
  'https://github.com/saghen/blink.cmp',
  'https://github.com/zbirenbaum/copilot.lua',
})

require('blink.cmp').setup({
  keymap = {
    preset = 'default',
    ['<Tab>'] = { 'select_next', 'fallback' },
    ['<S-Tab>'] = { 'select_prev', 'fallback' },
  },
  appearance = {
    use_nvim_cmp_as_default = true,
    nerd_font_variant = 'mono',
  },
  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer', 'copilot' },
    providers = {
      copilot = {
        name = 'copilot',
        module = 'blink-cmp-copilot',
        score_offset = 100,
        async = true,
      },
    },
  },
  completion = {
    ghost_text = { enabled = true },
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
    },
  },
  signature = { enabled = true },
})

require('copilot').setup({
  -- Inline suggestions disabled — blink.cmp handles display via the source
  suggestion = { enabled = false },
  panel = { enabled = false },
})
