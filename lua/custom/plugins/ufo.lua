local ufo = require 'ufo'

vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldnestmax = 4
vim.o.foldenable = true

vim.keymap.set('n', 'zR', function() ufo.openAllFolds() end)

vim.keymap.set('n', 'zM', function() ufo.closeAllFolds() end)

vim.keymap.set('n', 'zK', function()
  local winid = ufo.peekFoldedLinesUnderCursor()
  if not winid then vim.lsp.buf.hover() end
end, { desc = 'Peek Fold' })
local handler = function(virtText, lnum, endLnum, width, truncate)
  local newVirtText = {}
  local suffix = (' 󰁂 %d '):format(endLnum - lnum)
  local sufWidth = vim.fn.strdisplaywidth(suffix)
  local targetWidth = width - sufWidth
  local curWidth = 0

  for _, chunk in ipairs(virtText) do
    local chunkText = chunk[1]
    local chunkWidth = vim.fn.strdisplaywidth(chunkText)

    if targetWidth > curWidth + chunkWidth then
      table.insert(newVirtText, chunk)
    else
      chunkText = truncate(chunkText, targetWidth - curWidth)
      local hlGroup = chunk[2]
      table.insert(newVirtText, { chunkText, hlGroup })
      chunkWidth = vim.fn.strdisplaywidth(chunkText)

      if curWidth + chunkWidth < targetWidth then suffix = suffix .. (' '):rep(targetWidth - curWidth - chunkWidth) end
      break
    end
    curWidth = curWidth + chunkWidth
  end

  table.insert(newVirtText, { suffix, 'MoreMsg' })
  return newVirtText
end

vim.cmd [[
  highlight UfoFoldedEllipsis ctermfg=DarkCyan guifg=#569CD6
  highlight UfoCursorFoldedLine ctermbg=DarkGray guibg=#3E3E3E
]]

require('ufo').setup {
  fold_virt_text_handler = handler,

  enable_get_fold_virt_text = true,

  preview = {
    win_config = {
      border = 'rounded',
      winhighlight = 'Normal:Folded',
      winblend = 0,
      maxheight = 25,
    },
    mappings = {
      scrollU = '<C-b>',
      scrollD = '<C-f>',
      jumpTop = 'gg',
      jumpBot = 'G',
    },
  },
}

vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'Recompute ufo folds when an LSP folding provider attaches',
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client or not client:supports_method('textDocument/foldingRange', ev.buf) then return end
    vim.schedule(function()
      local ufo = require 'ufo'
      if vim.api.nvim_buf_is_valid(ev.buf) and ufo.hasAttached(ev.buf) then ufo.enableFold(ev.buf) end
    end)
  end,
})
