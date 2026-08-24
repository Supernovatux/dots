require('lspsaga').setup {
  symbol_in_winbar = {
    enable = true,
    separator = ' › ',
    hide_keyword = true,
    show_file = true,
    folder_level = 1,
    color_mode = true,
    delay = 300,
  },
  code_action = {
    num_shortcut = true,
    show_server_name = true,
    extend_gitsigns = false,
  },
}

local map = function(keys, cmd, desc, mode)
  vim.keymap.set(mode or 'n', keys, cmd, { desc = desc, noremap = true, silent = true })
end

-- Hover (press gh twice to enter the float and scroll)
map('gh', '<cmd>Lspsaga hover_doc<cr>',             'Hover documentation')

-- Code actions
map('<leader>la', '<cmd>Lspsaga code_action<cr>',   'Code action')
map('<leader>la', '<cmd>Lspsaga code_action<cr>',   'Code action', 'v')

-- Diagnostics
map(']d', '<cmd>Lspsaga diagnostic_jump_next<cr>',  'Next diagnostic')
map('[d', '<cmd>Lspsaga diagnostic_jump_prev<cr>',  'Prev diagnostic')
map('<leader>ld', '<cmd>Lspsaga show_line_diagnostics<cr>',      'Line diagnostics')
map('<leader>lD', '<cmd>Lspsaga show_buf_diagnostics<cr>',       'Buffer diagnostics')

require('which-key').add {
  { ']d',         desc = 'Next diagnostic' },
  { '[d',         desc = 'Prev diagnostic' },
}
