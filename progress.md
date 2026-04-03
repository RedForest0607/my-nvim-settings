## Completed
- Split LSP setup into `lua/config/lsp/` modules to separate server definitions from bootstrap logic.
- Disabled `mason-lspconfig` automatic server enabling on Neovim 0.10 to avoid the `vim.lsp.enable()` runtime error.
- Moved Treesitter parser installation to a writable local directory under the config repo to avoid startup permission warnings.
- Added a startup compatibility filter to suppress the known `nvim-lspconfig` 0.10 deprecation warning without muting unrelated deprecations.
- Added a dedicated `bufferline.nvim` plugin module so open buffers are shown as tabs with modified-state indicators and Neo-tree-aware layout.
- Added buffer tab navigation keymaps for previous/next buffer and quick close.

## Next
- Upgrade to Neovim 0.11+ and refresh plugin locks so `nvim-lspconfig`/`mason-lspconfig` can use their current APIs without compatibility shims.
- Allow parser downloads once so Treesitter can populate the new parser directory.
