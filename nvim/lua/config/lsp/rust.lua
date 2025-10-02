vim.lsp.config('rust_analyzer', {
    capabilities = require('cmp_nvim_lsp').default_capabilities(),
    settings = {
        ["rust-analyzer"] = {
            rustfmt = {
                rangeFormatting = {
                    enable = true,
                },
            },
            checkOnSave = true,
            check = {
                enable = true,
                command = "clippy",
                features = "all",
            },
        },
    },
})
