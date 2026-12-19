require('neotest').setup {
  adapters = {
    require 'neotest-vitest' {},

    require 'neotest-jest' {
      isTestFile = function(path)
        local ok, result = pcall(require('neotest-jest.jest-util').defaultIsTestFile, path)
        return ok and result
      end,
    },
  },

  diagnostic = {
    enabled = true,
  },

  status = {
    enabled = true,
    virtual_text = true,
  },

  output = {
    open_on_run = false,
  },
}
local keys = {
  {
    '<leader>tt',
    function() require('neotest').run.run() end,
    desc = 'Run this nearest test',
  },
  {
    '<leader>ta',
    function() require('neotest').run.run(vim.fn.expand '%') end,
    desc = 'Run all tests on file',
  },
  {
    '<leader>tl',
    function() require('neotest').run.run_last() end,
    desc = 'Run last test',
  },
  {
    '<leader>ts',
    function() require('neotest').summary.toggle() end,
    desc = 'Toggle test summary',
  },
  {
    '<leader>to',
    function() require('neotest').output.open { enter = true } end,
    desc = 'Show test output',
  },
  {
    '<leader>tO',
    function() require('neotest').output_panel.toggle() end,
    desc = 'Toggle output panel',
  },
  {
    '<leader>tw',
    function() require('neotest').watch.toggle(vim.fn.expand '%') end,
    desc = 'Toggle test watch',
  },
  {
    '<leader>tq',
    function() require('neotest').run.stop() end,
    desc = 'Stop tests',
  },
}
for _, key in ipairs(keys) do
  vim.keymap.set(key.mode or 'n', key[1], key[2], { desc = key.desc })
end
