vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'codesnap.nvim' and (kind == 'update' or kind == 'install') then
      if not ev.data.active then vim.cmd.packadd('codesnap.nvim') end
      vim.fn.jobstart({ 'make' }, { cwd = ev.data.spec.path })
    end
  end,
})

vim.pack.add({
  'https://github.com/catppuccin/nvim',
  'https://github.com/goolord/alpha-nvim',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/rcarriga/nvim-notify',
  'https://github.com/folke/noice.nvim',
  'https://github.com/lukas-reineke/indent-blankline.nvim',
  'https://github.com/norcalli/nvim-colorizer.lua',
  'https://github.com/xiyaowong/nvim-transparent',
  'https://github.com/folke/twilight.nvim',
  'https://github.com/folke/zen-mode.nvim',
  'https://github.com/mistricky/codesnap.nvim',
})

-- Colorscheme (set up first so other plugins inherit correct highlights)
require('catppuccin').setup({
  flavour = 'mocha',
  integrations = {
    treesitter = true,
    telescope = { enabled = true },
    which_key = false,
    indent_blankline = { enabled = true },
    gitsigns = true,
    mason = true,
    noice = true,
    notify = true,
    lsp_trouble = true,
  },
})
vim.cmd.colorscheme('catppuccin')

-- Dashboard
local alpha = require('alpha')
local dashboard = require('alpha.themes.dashboard')
dashboard.section.header.val = {
  '                                                     ',
  '  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ',
  '  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ',
  '  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ',
  '  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ',
  '  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ',
  '  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ',
  '                                                     ',
}
dashboard.section.buttons.val = {
  dashboard.button('e', '  > New File', '<cmd>ene<CR>'),
  dashboard.button('o', '  > File Explorer', '<cmd>Oil<CR>'),
  dashboard.button('f', '󰱼  > Find File', '<cmd>Telescope find_files<CR>'),
  dashboard.button('g', '  > Find Word', '<cmd>Telescope live_grep<CR>'),
  dashboard.button('r', '  > Recent Files', '<cmd>Telescope oldfiles<CR>'),
  dashboard.button('q', '  > Quit', '<cmd>qa<CR>'),
}
alpha.setup(dashboard.opts)
vim.cmd([[autocmd FileType alpha setlocal nofoldenable]])

-- Statusline
require('lualine').setup({
  options = {
    theme = 'catppuccin',
    component_separators = { left = '', right = '' },
    section_separators = { left = '', right = '' },
    globalstatus = true,
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff', 'diagnostics' },
    lualine_c = { { 'filename', path = 1 } },
    lualine_x = { 'encoding', 'fileformat', 'filetype' },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
})

-- Notifications / command palette
require('noice').setup({
  lsp = {
    override = {
      ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
      ['vim.lsp.util.stylize_markdown'] = true,
    },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
    lsp_doc_border = false,
  },
  routes = {
    {
      filter = {
        event = 'msg_show',
        any = {
          { find = '%d+L, %d+B' },
          { find = '; after #%d+' },
          { find = '; before #%d+' },
          { find = '%d fewer lines' },
          { find = '%d more lines' },
        },
      },
      opts = { skip = true },
    },
  },
})
vim.keymap.set('n', '<leader>nn', ':Noice dismiss<CR>', { noremap = true, silent = true })

-- Indent guides
require('ibl').setup({
  indent = { char = '┊' },
  scope = { enabled = true },
})

-- Color highlighting
require('colorizer').setup()

-- Transparency toggle
require('transparent').setup({ enable = false })

-- Zen mode
require('zen-mode').setup({
  window = {
    backdrop = 0.95,
    width = 120,
    height = 1,
    options = {
      signcolumn = 'no',
      number = false,
      relativenumber = false,
    },
  },
  plugins = {
    options = {
      enabled = true,
      ruler = true,
      showcmd = false,
      laststatus = 0,
    },
    twilight = { enabled = false },
    gitsigns = { enabled = false },
    tmux = { enabled = true },
  },
})
vim.keymap.set('n', '<leader>zm', '<cmd>ZenMode<CR>', { desc = 'Toggle Zen Mode' })

-- Code screenshots
require('codesnap').setup({
  border = 'rounded',
  has_breadcrumbs = true,
  bg_theme = 'grape',
  watermark = '',
})
