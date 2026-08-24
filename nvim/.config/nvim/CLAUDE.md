# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A custom Neovim configuration built from scratch. Modular Lua config using Neovim's built-in package manager (`vim.pack.add`). No external plugin manager (no lazy.nvim, no packer).

## Common commands

There's no build/lint/test suite — this is a Neovim config, so "testing" means confirming it loads without error and reloading it in a running session.

- Verify the config loads cleanly (headless, no UI): `nvim --headless -u init.lua -c 'qa'` — any Lua error prints to stderr.
- Install/update plugins after editing `packages.lua`: open nvim, run `:lua vim.pack.update()` (or restart nvim, which installs new entries on `vim.pack.add` automatically).
- Reload after editing config: restart nvim — there is no hot-reload.

## Architecture

**Entry point**: `init.lua` — sets leader key, then requires all config modules in order.

**Load order matters**: `packages` first (installs plugins), then `colorscheme` before other UI plugins.

```
init.lua
└── lua/config/
    ├── packages.lua          # all vim.pack.add calls — add new plugins here
    ├── options.lua           # vim.o settings
    ├── keymaps.lua           # general keymaps + which-key group registrations
    ├── autocmds.lua          # autocommands (treesitter highlighting, spell check, format-on-save, mkdir on save)
    ├── treesitter.lua        # registers system-installed parsers from /usr/lib/tree_sitter/
    └── plugins/
        ├── colorscheme.lua   # oxocarbon
        ├── nvim-tree.lua     # file explorer
        ├── which-key.lua     # keymap hints
        ├── telescope.lua     # fuzzy finder + keymaps
        ├── lsp.lua           # LspAttach autocmd, server enables, LSP keymaps
        ├── lspsaga.lua       # enhanced LSP UI (hover, code actions, diagnostics, breadcrumbs)
        └── autopairs.lua     # auto-close brackets/quotes
```

## Adding a plugin

1. Add the GitHub URL to `lua/config/packages.lua` inside `vim.pack.add {}`
2. Create `lua/config/plugins/<name>.lua` with the `require().setup{}` call and keymaps
3. Add `require('config.plugins.<name>')` to `init.lua`

## Plugins installed

| Plugin | Purpose |
|--------|---------|
| `oxocarbon.nvim` | Colorscheme (IBM Carbon inspired) |
| `nvim-tree.lua` | File explorer |
| `which-key.nvim` | Keymap hint popups |
| `telescope.nvim` + `plenary.nvim` | Fuzzy finder |
| `nvim-lspconfig` | LSP server configs (provides `lsp/` defaults for `vim.lsp.enable`) |
| `lspsaga.nvim` | Enhanced LSP UI — hover, code actions, diagnostics, breadcrumbs |
| `nvim-autopairs` | Auto-close brackets/quotes |
| `nvim-web-devicons` | File icons (dependency) |

## LSP servers

Configured in `lua/config/plugins/lsp.lua` via `vim.lsp.config` + `vim.lsp.enable` (Neovim 0.11+ API — do NOT use `require('lspconfig').server.setup{}`):

| Server | Filetypes |
|--------|-----------|
| `clangd` | c, cpp, objc, objcpp, cuda |
| `basedpyright` | python |
| `rust_analyzer` | rust |
| `texlab` | tex |
| `cmake` | cmake |

To add a new server: `vim.lsp.enable('server_name')` at the bottom of `lsp.lua`. Override defaults with `vim.lsp.config('server_name', { ... })` before the enable call.

A single `LspAttach` autocmd in `lsp.lua` (not per-server config) wires up cross-cutting behavior for every server that attaches: inlay hints, completion (`vim.lsp.completion.enable` with a `TextChangedI` autocmd that force-triggers on any identifier char, since the built-in autotrigger only fires on server trigger characters like `.`), and diagnostic display config.

## Treesitter

Built-in Neovim treesitter (no nvim-treesitter plugin). Parsers are system-installed packages. Registered in `lua/config/treesitter.lua` via `vim.treesitter.language.add`. Highlighting enabled via `FileType` autocmd in `autocmds.lua`.

Bundled with Neovim: `c`, `lua`, `vim`, `vimdoc`, `query`, `markdown`, `markdown_inline`
System-installed (registered manually): `cpp`, `python`, `rust` — from `/usr/lib/tree_sitter/<lang>.so`. `cmake` is the exception, loaded from `/usr/lib/libtree-sitter-cmake.so` via the `path` override in the `parsers` table (its package doesn't follow the `/usr/lib/tree_sitter/` naming convention).

To add a new parser: install the `tree-sitter-<lang>` package, then add an entry to the `parsers` table in `lua/config/treesitter.lua`. Use the `path` field if the `.so` doesn't live at the default `/usr/lib/tree_sitter/<lang>.so` location.

## Key leader groups

| Prefix | Group |
|--------|-------|
| `<leader>f` | find (telescope) |
| `<leader>l` | lsp |
| `<leader>e` | explorer (nvim-tree) |
| `<leader>b` | buffer |
| `<leader>w` | window |
| `<leader>t` | tab |
| `gc` | comment (built-in) |

## Notable keymaps

| Key | Action |
|-----|--------|
| `gd` / `gr` / `gi` | LSP definition / references / implementation |
| `gh` | Lspsaga hover docs |
| `gs` | LSP signature help |
| `]d` / `[d` | Next / prev diagnostic |
| `]c` / `[c` | Next / prev diff change |
| `do` / `dp` | Diff obtain / put |
| `<M-w>` (insert) | Autopairs fast wrap |
| `<C-j>` / `<C-k>` (insert) | Next/prev completion item when popup is visible, else literal key |
| `<Tab>` / `<S-Tab>` (insert/select) | Jump to next/prev LSP snippet placeholder, else literal key |
| `jj` (insert) | Escape |
