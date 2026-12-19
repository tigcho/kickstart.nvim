require('tailwind-fold').setup {}
local keys = {
  {
    '<leader>tf',
    function() require('tailwind-fold.conceal').toggle() end,
    desc = 'Toggle Tailwind class folding',
  },
}
for _, key in ipairs(keys) do
  vim.keymap.set(key.mode or 'n', key[1], key[2], { desc = key.desc })
end
