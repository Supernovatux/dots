-- Enable built-in treesitter highlighting for every filetype that has a parser
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

-- Spell check for prose/markup filetypes
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'markdown', 'text', 'tex', 'gitcommit', 'rst', 'asciidoc' },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = 'en_us'
  end,
})

-- Auto-format on save for LSP-attached buffers
vim.api.nvim_create_autocmd('BufWritePre', {
  callback = function(args)
    if #vim.lsp.get_clients({ bufnr = args.buf }) > 0 then
      vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 })
    end
  end,
})

-- Auto-create parent directories on save
vim.api.nvim_create_autocmd('BufWritePre', {
  callback = function(event)
    local dir = vim.fn.fnamemodify(event.file, ':h')
    if not vim.uv.fs_stat(dir) then
      vim.fn.mkdir(dir, 'p')
    end
  end,
})
