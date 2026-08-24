local telescope = require('telescope')
local builtin = require('telescope.builtin')

telescope.setup {}

local map = function(keys, fn, desc)
  vim.keymap.set('n', keys, fn, { desc = desc, noremap = true, silent = true })
end

map('<leader>ff', builtin.find_files,  'Find files')
map('<leader>fg', builtin.live_grep,   'Grep')
map('<leader>fr', builtin.oldfiles,    'Recent files')

require('which-key').add {
  { '<leader>f', group = 'find' },
}
