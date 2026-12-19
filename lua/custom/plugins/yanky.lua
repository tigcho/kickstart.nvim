require('yanky').setup {
  ring = {
    history_length = 100,
    storage = 'shada',
    sync_with_numbered_registers = true,
    cancel_event = 'update',
    ignore_registers = { '_' },
    update_register_on_cycle = false,
    permanent_wrapper = nil,
  },
  system_clipboard = {
    sync_with_ring = true,
  },
  highlight = {
    on_put = false,
    on_yank = false,
    timer = 0,
  },
}
local keys = {
  {
    '<leader>p',
    function() require('telescope').extensions.yank_history.yank_history() end,
    mode = { 'n', 'x' },
    desc = 'Yank History',
  },
  { 'p', '<Plug>(YankyPutAfter)', mode = { 'n', 'x' }, desc = 'Put yanked text after cursor' },
  { 'P', '<Plug>(YankyPutBefore)', mode = { 'n', 'x' }, desc = 'Put yanked text before cursor' },
  { '[y', '<Plug>(YankyPreviousEntry)', desc = 'Previous yank' },
  { ']y', '<Plug>(YankyNextEntry)', desc = 'Next yank' }, -- { ']p', '<Plug>(YankyPutIndentAfterLinewise)', desc = 'Put indented after cursor (linewise)' },
  { '[p', '<Plug>(YankyPutIndentBeforeLinewise)', desc = 'Put indented before cursor (linewise)' },
  { ']p', '<Plug>(YankyPutIndentAfterLinewise)', desc = 'Put indented after cursor (linewise)' },

  {
    '>p',
    'a <Esc><Plug>(YankyPutAfterCharwiseJoined)',
    desc = 'Paste trimmed inline after + leading space',
  },
  {
    '<p',
    '<Plug>(YankyGPutBeforeCharwiseJoined)i <Esc>h',
    desc = 'Paste trimmed inline before + trailing space',
  },
}
for _, key in ipairs(keys) do
  vim.keymap.set(key.mode or 'n', key[1], key[2], { desc = key.desc })
end
