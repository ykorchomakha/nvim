require('mason-lspconfig').setup(
    {
        automatic_installation = true,
        ensure_installed = {
            'clangd',
            'gopls',
            'kotlin_lsp',
            'lua_ls',
            'pyright',
            'ruff',
            'ts_ls',
        },
    }
)

