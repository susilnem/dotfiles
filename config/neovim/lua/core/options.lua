-- Leader must be set before plugins load
vim.g.mapleader = ','
vim.g.maplocalleader = '\\'

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = 'yes'

opt.mouse = 'a'
opt.clipboard = 'unnamedplus'

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

opt.wrap = false
opt.scrolloff = 5
opt.sidescrolloff = 8

opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true
opt.background = 'dark'
opt.splitright = true
opt.splitbelow = true

opt.undofile = true
opt.swapfile = false
opt.backup = false

opt.updatetime = 250
opt.timeoutlen = 300

opt.completeopt = 'menuone,noselect'
opt.conceallevel = 2

opt.hidden = true
opt.laststatus = 3

-- Filetype-specific indentation
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'javascript', 'typescript', 'typescriptreact', 'javascriptreact', 'json', 'yaml', 'html', 'css', 'svelte', 'graphql' },
  callback = function()
    opt.tabstop = 2
    opt.shiftwidth = 2
  end,
})

-- OSC52 clipboard for SSH sessions
if vim.env.SSH_TTY ~= nil then
  local osc52 = require('vim.ui.clipboard.osc52')
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
      ['+'] = osc52.copy('+'),
      ['*'] = osc52.copy('*'),
    },
    paste = {
      ['+'] = osc52.paste('+'),
      ['*'] = osc52.paste('*'),
    },
  }
end
