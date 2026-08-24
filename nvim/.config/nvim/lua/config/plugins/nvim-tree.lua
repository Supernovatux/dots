-- Disable netrw (recommended by nvim-tree)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require('nvim-tree').setup {
  view = {
    width = 35,
    side = 'left',
  },
  renderer = {
    group_empty = true,   -- collapse empty folders into one line
    highlight_git = true,
    icons = {
      show = {
        git = true,
        file = true,
        folder = true,
      },
    },
  },
  filters = {
    dotfiles = false,     -- show dotfiles
  },
  git = {
    enable = true,
    ignore = false,       -- show git-ignored files (dimmed)
  },
  actions = {
    open_file = {
      quit_on_open = false,
    },
  },
}

local map = vim.keymap.set
map('n', '<leader>e',  '<cmd>NvimTreeToggle<cr>',   { desc = 'Toggle file tree',        noremap = true, silent = true })
map('n', '<leader>ef', '<cmd>NvimTreeFindFile<cr>',  { desc = 'Reveal file in tree',     noremap = true, silent = true })
map('n', '<leader>ec', '<cmd>NvimTreeCollapse<cr>',  { desc = 'Collapse tree',           noremap = true, silent = true })

require('which-key').add {
  { '<leader>e', group = 'explorer' },
}
