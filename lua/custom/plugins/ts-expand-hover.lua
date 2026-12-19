local hover = require 'ts_expand_hover'
hover.setup { keymaps = { hover = false } }
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'typescript', 'typescriptreact' },
  callback = function(ev) vim.keymap.set('n', 'K', hover.hover, { buffer = ev.buf, desc = 'TypeScript expandable hover' }) end,
})
