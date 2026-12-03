

return function(on_attach, capabilities)
    vim.lsp.config("efm", {
        cmd = { "efm-langserver" },

        filetypes = {
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "html",
            "css",
            "json",
            "jsonc",
            "lua",
            "python",
        },

        on_attach = on_attach,
        capabilities = capabilities,

        init_options = {
            documentFormatting = true,
            documentRangeFormatting = true,
            codeAction = true,
        },

        settings = {
            rootMarkers = { ".git/" },

            languages = {
                javascript = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                    {
                        lintCommand = "eslint_d -f unix --stdin --stdin-filename ${INPUT}",
                        lintStdin = true,
                        lintFormats = { "%f:%l:%c: %m" },
                    },
                },

                javascriptreact = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                    {
                        lintCommand = "eslint_d -f unix --stdin --stdin-filename ${INPUT}",
                        lintStdin = true,
                        lintFormats = { "%f:%l:%c: %m" },
                    },
                },

                typescript = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                    {
                        lintCommand = "eslint_d -f unix --stdin --stdin-filename ${INPUT}",
                        lintStdin = true,
                        lintFormats = { "%f:%l:%c: %m" },
                    },
                },

                typescriptreact = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                    {
                        lintCommand = "eslint_d -f unix --stdin --stdin-filename ${INPUT}",
                        lintStdin = true,
                        lintFormats = { "%f:%l:%c: %m" },
                    },
                },

                html = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                },

                css = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                },

                json = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                },

                jsonc = {
                    {
                        formatCommand = "prettier --stdin-filepath ${INPUT}",
                        formatStdin = true,
                    },
                },

                lua = {
                    {
                        formatCommand = "stylua -",
                        formatStdin = true,
                    },
                },

                python = {
                    {
                        formatCommand = "black --quiet -",
                        formatStdin = true,
                    },
                    {
                        lintCommand = "flake8 --stdin-display-name ${INPUT} -",
                        lintStdin = true,
                        lintFormats = { "%f:%l:%c: %m" },
                    },
                },
            },
        },
    })

    vim.lsp.enable("efm")
end

