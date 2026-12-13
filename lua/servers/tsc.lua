return function(on_attach, capabilities)
    vim.lsp.config("tsc", {
        on_attach = on_attach,
        capabilities = capabilities,
    })

    vim.lsp.enable("tsc")
end
