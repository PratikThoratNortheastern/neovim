return function(on_attach, capabilities)
    vim.lsp.config("cssls", {
        on_attach = on_attach,
        capabilities = capabilities,
    })

    vim.lsp.enable("cssls")
end
