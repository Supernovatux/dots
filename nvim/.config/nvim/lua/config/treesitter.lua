-- System-installed tree-sitter query files live here
vim.opt.runtimepath:append('/usr/share/tree-sitter')

-- Register system-installed parsers (from /usr/lib/tree_sitter/)
local parsers = {
  { lang = 'cpp',    filetypes = { 'cpp', 'cc', 'cxx', 'c++', 'hpp', 'cuda' } },
  { lang = 'python', filetypes = { 'python' } },
  { lang = 'rust',   filetypes = { 'rust' } },
  { lang = 'cmake',  filetypes = { 'cmake' }, path = '/usr/lib/libtree-sitter-cmake.so' },
}

for _, p in ipairs(parsers) do
  vim.treesitter.language.add(p.lang, {
    path = p.path or ('/usr/lib/tree_sitter/' .. p.lang .. '.so'),
    filetype = p.filetypes,
  })
end
