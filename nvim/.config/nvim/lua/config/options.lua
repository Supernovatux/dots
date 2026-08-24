local o = vim.o

-- Indentation
o.autoindent = true
o.smartindent = true

-- Line numbers
o.number = true
o.relativenumber = true

-- Search
o.hlsearch = true    -- highlight all matches
o.incsearch = true   -- highlight as you type
o.ignorecase = true  -- case-insensitive by default
o.smartcase = true   -- case-sensitive when query has uppercase

-- Display
o.wrap = true
o.linebreak = true   -- wrap at word boundaries, not mid-word
vim.opt.inccommand = 'split'  -- live preview of :s substitutions in a split

-- Completion popup: show menu, don't auto-insert or auto-select
vim.o.completeopt = 'menu,menuone,noinsert,noselect'

-- Clipboard
o.clipboard = 'unnamedplus'

-- Syntax
vim.cmd('syntax on')
