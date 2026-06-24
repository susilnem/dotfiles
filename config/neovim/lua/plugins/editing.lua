vim.pack.add({
  'https://github.com/windwp/nvim-autopairs',
  'https://github.com/numToStr/Comment.nvim',
  'https://github.com/kylechui/nvim-surround',
  'https://github.com/tpope/vim-sleuth',
  'https://github.com/kamykn/spelunker.vim',
  'https://github.com/christoomey/vim-tmux-navigator',
  'https://github.com/lambdalisue/suda.vim',
  'https://github.com/jamessan/vim-gnupg',
})

require('nvim-autopairs').setup()
require('Comment').setup()
require('nvim-surround').setup()

-- vim-sleuth, vim-tmux-navigator, suda.vim configure themselves on load

-- GPG: read recipients from env (set VimGPGDefaultRecipients=email1,email2 in shell)
local default_recipients_raw = os.getenv('VimGPGDefaultRecipients') or ''
local default_recipients = {}
for str in string.gmatch(default_recipients_raw, '([^,]+)') do
  table.insert(default_recipients, str)
end
vim.g.GPGDefaultRecipients = default_recipients
vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
  pattern = { '*.gpg' },
  command = 'User GnuPG setl textwidth=72',
})

vim.g.spelunker_check_type = 2
vim.g.spelunker_highlight_type = 2
vim.g.spelunker_disable_uri_checking = 1
vim.g.spelunker_disable_acronym_checking = 1
vim.g.spelunker_disable_backquoted_checking = 1
vim.keymap.set('n', '<leader>ss', ':call spelunker#correct_from_list(expand(\'<cword>\'))<CR>',
  { silent = true, desc = 'Spelling suggestions' })
