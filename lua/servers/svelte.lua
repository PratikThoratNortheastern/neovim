return function(on_attach, capabilities)
    vim.lsp.config("svelte", {
        on_attach = on_attach,
        capabilities = capabilities,
    })

    vim.lsp.enable("svelte")
end
