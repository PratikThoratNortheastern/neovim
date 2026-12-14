return function(on_attach, capabilities)
    vim.lsp.config("vue_ls", {
        on_attach = on_attach,
        capabilities = capabilities,
    })

    vim.lsp.enable("vue_ls")
end
