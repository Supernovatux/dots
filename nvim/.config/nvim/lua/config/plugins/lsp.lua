local builtin = require('telescope.builtin')

-- Enable inlay hints and all hint levels on every LSP attach
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then return end

    if client:supports_method('textDocument/inlayHint') then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end

    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, args.data.client_id, args.buf, { autotrigger = true })
      -- autotrigger only fires on server trigger chars (., ->, ::); this covers identifiers
      vim.api.nvim_create_autocmd('TextChangedI', {
        buffer = args.buf,
        callback = function()
          local col = vim.fn.col('.') - 1
          if col > 0 and vim.fn.getline('.'):sub(col, col):match('[%w_]') then
            vim.lsp.completion.get()
          end
        end,
      })
    end

    if client:supports_method('textDocument/publishDiagnostics') then
      vim.diagnostic.config {
        virtual_text = { severity = nil },  -- show all severities inline
        signs = true,
        underline = true,
        update_in_insert = true,
      }
    end
  end,
})

local map = function(keys, fn, desc)
  vim.keymap.set('n', keys, fn, { desc = desc, noremap = true, silent = true })
end

-- Go-to (g prefix is conventional for navigation)
map('gd', builtin.lsp_definitions,       'Go to definition')
map('gr', builtin.lsp_references,        'Go to references')
map('gi', builtin.lsp_implementations,   'Go to implementation')
map('gs', vim.lsp.buf.signature_help,    'Signature help')
map('gh', '<cmd>Lspsaga hover_doc<cr>',   'Hover documentation')

-- LSP actions (leader + l)
map('<leader>lr', vim.lsp.buf.rename,                    'Rename symbol')

-- LSP search (leader + l)
map('<leader>ls', builtin.lsp_document_symbols,          'Document symbols')
map('<leader>lw', builtin.lsp_dynamic_workspace_symbols, 'Workspace symbols')

require('which-key').add {
  { '<leader>l', group = 'lsp' },
}

-- Servers (vim.lsp.config + vim.lsp.enable is the 0.11+ API;
-- lspconfig's lsp/clangd.lua provides cmd, filetypes, root_markers defaults)
vim.lsp.config('clangd', {
  cmd = { 'clangd', '--fallback-style=Google' },
  init_options = {
    usePlaceholders = true,
    completeUnimported = true,
    clangdFileStatus = true,
  },
})

vim.lsp.enable('clangd')
vim.lsp.enable('basedpyright')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('texlab')
vim.lsp.enable('cmake')
