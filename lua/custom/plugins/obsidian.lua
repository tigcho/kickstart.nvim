local opts = {
  legacy_commands = false, -- this will be removed in 4.0.0
  workspaces = {
    {
      name = 'personal',
      path = '~/vaults/personal',
    },
    {
      name = 'work',
      path = '~/vaults/work',
    },
  },
  picker = {
    name = 'telescope.nvim',
  },
  ui = {
    enable = false,
  },
  checkbox = {
    enabled = true,
    create_new = true,
    order = { ' ', 'x', '>' },
  },
  callbacks = {
    enter_note = function() vim.cmd 'normal! G' end,
  },
}
opts.workspaces = vim.tbl_filter(function(ws) return vim.fn.isdirectory(vim.fn.expand(ws.path)) == 1 end, opts.workspaces)

if #opts.workspaces > 0 then
  require('obsidian').setup(opts)
  vim.keymap.set('n', '<leader>td', '<cmd>Obsidian today<CR>', { desc = 'Obsidian Today' })
end
