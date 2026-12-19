require('lsp_signature').setup {
  debug = false, -- set to true to enable debug logging/
  log_path = vim.fn.stdpath 'cache' .. '/lsp_signature.log', -- log dir when debug is on
  verbose = false, -- show debug line number

  bind = true, -- This is mandatory, otherwise border config won't get registered.
  doc_lines = 10, -- will show two lines of comment/doc(if there are more than two lines in doc, will be truncated);

  max_height = 20, -- max height of signature floating_window, include borders
  max_width = function() return math.floor(vim.api.nvim_win_get_width(0) * 0.8) end, -- max_width of signature floating_window, line will be wrapped if exceed max_width
  wrap = false, -- allow doc/signature text wrap inside floating_window, useful if your lsp return doc/sig is too long
  floating_window = false, -- show hint in a floating window, set to false for virtual text only mode

  floating_window_above_cur_line = true, -- try to place the floating above the current line when possible Note:

  floating_window_off_x = 1, -- adjust float windows x position.
  floating_window_off_y = 0, -- adjust float windows y position. e.g -2 move window up 2 lines; 2 move down 2 lines

  close_timeout = 0, -- close floating window after ms when laster parameter is entered
  fix_pos = true, -- set to true, the floating window will not auto-close until finish all parameters
  hint_enable = true, -- virtual hint enable
  hint_prefix = '🐼 ', -- Panda for parameter, NOTE: for the terminal not support emoji, might crash
  hint_scheme = 'String',
  hint_inline = function() return false end, -- should the hint be inline(nvim 0.10 only)?  default false
  hi_parameter = 'LspSignatureActiveParameter', -- how your parameter will be highlight
  vim.api.nvim_set_hl(0, 'LspSignatureActiveParameter', { fg = '#E5C07B', bg = '#3a3a3a', bold = true }),
  handler_opts = {
    border = 'rounded', -- double, rounded, single, shadow, none, or a table of borders
  },

  always_trigger = false, -- sometime show signature on new line or in middle of parameter can be confusing, set it to false for #58

  auto_close_after = nil, -- autoclose signature float win after x sec, disabled if nil.
  extra_trigger_chars = {}, -- Array of extra characters that will trigger signature completion, e.g., {"(", ","}
  zindex = 200, -- by default it will be on top of all floating windows, set to <= 50 send it to bottom

  padding = '', -- character to pad on left and right of signature can be ' ', or '|'  etc

  transparency = nil, -- disabled by default, allow floating win transparent value 1~100
  shadow_blend = 36, -- if you using shadow as border use this set the opacity
  shadow_guibg = 'Black', -- if you using shadow as border use this set the color e.g. 'Green' or '#121315'
  timer_interval = 0, -- default timer check interval set to lower value if you want to reduce latency
  toggle_key = nil, -- toggle signature on and off in insert mode,  e.g. toggle_key = '<M-x>'
  toggle_key_flip_floatwin_setting = false, -- true: toggle floating_windows: true|false setting after toggle key pressed

  select_signature_key = nil, -- cycle to next signature, e.g. '<M-n>' function overloading
  move_signature_window_key = nil, -- move the floating window, e.g. {'<M-k>', '<M-j>'} to move up and down, or
  move_cursor_key = nil, -- imap, use nvim_set_current_win to move cursor between current win and floating window
  keymaps = {}, -- relate to move_cursor_key; the keymaps inside floating window with arguments of bufnr
}
