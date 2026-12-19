require('auto-save').setup {
  enabled = true,
  trigger_events = {
    immediate_save = { 'CursorHold' },
    defer_save = {},
    cancel_deferred_save = { 'InsertEnter' },
  },
  condition = nil,
  write_all_buffers = false,
  noautocmd = false,
  lockmarks = false,
  debounce_delay = 1250,
  debug = false,
}
local keys = {
  { '<leader>n', ':ASToggle<CR>', desc = 'Toggle auto-save' },
}
for _, key in ipairs(keys) do
  vim.keymap.set(key.mode or 'n', key[1], key[2], { desc = key.desc })
end
