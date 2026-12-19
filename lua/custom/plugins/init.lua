require('oil').setup { view_options = { show_hidden = true } }

vim.keymap.set({ 'n', 'v' }, '<C-y>', require('nvim-emmet').wrap_with_abbreviation)

require('neoclip').setup()
vim.keymap.set('n', '<leader>`', '<cmd>Telescope neoclip<CR>', { desc = 'Neoclip history' })

vim.g.rainbow_delimiters = {
  highlight = {
    'RainbowDelimiterYellow',
    'RainbowDelimiterBlue',
    'RainbowDelimiterOrange',
    'RainbowDelimiterGreen',
    'RainbowDelimiterViolet',
    'RainbowDelimiterCyan',
  },
}

require 'custom.plugins.auto-save'
require 'custom.plugins.autotag'
require 'custom.plugins.dap-virtual-text'
require 'custom.plugins.effect-error-pretty'
require 'custom.plugins.fold-tailwind'
require 'custom.plugins.lsp_signature'
require 'custom.plugins.markdown-preview'
require 'custom.plugins.neotest'
require 'custom.plugins.nvim-lsp-endhints'
require 'custom.plugins.nvim-treesitter-textobjects'
require 'custom.plugins.obsidian'
require 'custom.plugins.overseer'
require 'custom.plugins.render-markdown'
require 'custom.plugins.trouble'
require 'custom.plugins.ts-expand-hover'
require 'custom.plugins.ufo'
require 'custom.plugins.yanky'
