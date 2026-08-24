-- jj exits insert mode
vim.keymap.set('i', 'jj', '<Esc>', { noremap = true, silent = true })

-- Completion popup navigation
vim.keymap.set('i', '<C-j>', function() return vim.fn.pumvisible() == 1 and '<C-n>' or '<C-j>' end, { expr = true, noremap = true })
vim.keymap.set('i', '<C-k>', function() return vim.fn.pumvisible() == 1 and '<C-p>' or '<C-k>' end, { expr = true, noremap = true })
-- <C-e> closes the popup (Vim default, no remapping needed)
-- <C-y> accepts the selected item (Vim default, no remapping needed)

-- Snippet placeholder navigation (Tab/S-Tab jump between LSP snippet args)
vim.keymap.set({ 'i', 's' }, '<Tab>', function()
  if vim.snippet.active({ direction = 1 }) then
    return '<cmd>lua vim.snippet.jump(1)<cr>'
  end
  return '<Tab>'
end, { expr = true, silent = true })

vim.keymap.set({ 'i', 's' }, '<S-Tab>', function()
  if vim.snippet.active({ direction = -1 }) then
    return '<cmd>lua vim.snippet.jump(-1)<cr>'
  end
  return '<S-Tab>'
end, { expr = true, silent = true })

-- Window splits
local wmap = function(k, v, desc)
  vim.keymap.set('n', k, v, { desc = desc, noremap = true, silent = true })
end

wmap('<leader>wv', '<cmd>vsplit<cr>',       'Vertical split')
wmap('<leader>ws', '<cmd>split<cr>',        'Horizontal split')
wmap('<leader>wc', '<cmd>close<cr>',        'Close window')
wmap('<leader>wo', '<cmd>only<cr>',         'Close all other windows')
wmap('<leader>wh', '<C-w>h',               'Focus left')
wmap('<leader>wj', '<C-w>j',               'Focus down')
wmap('<leader>wk', '<C-w>k',               'Focus up')
wmap('<leader>wl', '<C-w>l',               'Focus right')
wmap('<leader>wH', '<C-w>H',               'Move window far left')
wmap('<leader>wJ', '<C-w>J',               'Move window far down')
wmap('<leader>wK', '<C-w>K',               'Move window far up')
wmap('<leader>wL', '<C-w>L',               'Move window far right')
wmap('<leader>w=', '<C-w>=',               'Equalize window sizes')
wmap('<leader>wm', '<C-w>|<C-w>_',         'Maximize window')

-- Tabs
wmap('<leader>tn', '<cmd>tabnew<cr>',       'New tab')
wmap('<leader>tc', '<cmd>tabclose<cr>',     'Close tab')
wmap('<leader>to', '<cmd>tabonly<cr>',      'Close all other tabs')
wmap('<leader>t]', '<cmd>tabnext<cr>',      'Next tab')
wmap('<leader>t[', '<cmd>tabprevious<cr>',  'Prev tab')
wmap('<leader>t1', '1gt',                   'Go to tab 1')
wmap('<leader>t2', '2gt',                   'Go to tab 2')
wmap('<leader>t3', '3gt',                   'Go to tab 3')
wmap('<leader>t4', '4gt',                   'Go to tab 4')

-- Buffer management
local map = function(k, v, desc)
  vim.keymap.set('n', k, v, { desc = desc, noremap = true, silent = true })
end

map('<leader>bb', '<cmd>Telescope buffers<cr>',  'Pick buffer')
map('<leader>bn', '<cmd>bnext<cr>',               'Next buffer')
map('<leader>bp', '<cmd>bprevious<cr>',           'Prev buffer')
map('<leader>bd', '<cmd>bdelete<cr>',             'Delete buffer')
map('<leader>bD', '<cmd>bdelete!<cr>',            'Force delete buffer')
map('<leader>bs', '<cmd>write<cr>',               'Save buffer')
map('<leader>bS', '<cmd>wall<cr>',                'Save all buffers')
map('<leader>b`', '<cmd>b#<cr>',                  'Alternate buffer')

require('which-key').add {
  -- Windows
  { '<leader>w', group = 'window' },

  -- Tabs
  { '<leader>t', group = 'tab' },

  -- Buffers
  { '<leader>b', group = 'buffer' },

  -- Commenting
  { 'gc',  group = 'comment', mode = { 'n', 'v' } },
  { 'gcc', desc = 'Toggle line comment' },

  -- Diff (built-in, only active in diff mode)
  { '[c', desc = 'Prev diff change' },
  { ']c', desc = 'Next diff change' },
  { 'do', desc = 'Diff obtain (pull change into current)' },
  { 'dp', desc = 'Diff put (push change to other)' },

  -- Diagnostics
  { '[d', desc = 'Prev diagnostic' },
  { ']d', desc = 'Next diagnostic' },
}
