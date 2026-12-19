vim.g.no_plugin_maps = true

require('nvim-treesitter-textobjects').setup {
  select = {
    lookahead = true,
    selection_modes = {
      ['@parameter.outer'] = 'v', -- charwise
      ['@function.outer'] = 'V', -- linewise
      ['@class.outer'] = '<c-v>', -- blockwise
    },
    include_surrounding_whitespace = false,
  },
}

vim.keymap.set({ 'x', 'o' }, 'af', function() require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects') end)
vim.keymap.set({ 'x', 'o' }, 'if', function() require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects') end)
vim.keymap.set({ 'x', 'o' }, 'ac', function() require('nvim-treesitter-textobjects.select').select_textobject('@class.outer', 'textobjects') end)
vim.keymap.set({ 'x', 'o' }, 'ic', function() require('nvim-treesitter-textobjects.select').select_textobject('@class.inner', 'textobjects') end)
vim.keymap.set({ 'x', 'o' }, 'as', function() require('nvim-treesitter-textobjects.select').select_textobject('@local.scope', 'locals') end)

vim.keymap.set('n', '<leader>>', function() require('nvim-treesitter-textobjects.swap').swap_next '@parameter.inner' end)
vim.keymap.set('n', '<leader><', function() require('nvim-treesitter-textobjects.swap').swap_previous '@parameter.inner' end)
require('nvim-treesitter-textobjects').setup {
  move = {
    set_jumps = true,
  },
}

vim.keymap.set({ 'n', 'x', 'o' }, '>f', function() require('nvim-treesitter-textobjects.move').goto_next_start('@function.outer', 'textobjects') end)

vim.keymap.set({ 'n', 'x', 'o' }, '<f', function() require('nvim-treesitter-textobjects.move').goto_previous_start('@function.outer', 'textobjects') end)
