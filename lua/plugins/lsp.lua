-- ~/.config/nvim/lsp.lua
-- IMPORTANT: make sure to setup neodev BEFORE lspconfig
return {
    "neovim/nvim-lspconfig",
    config = function()
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        local on_attach = function(client, bufnr)
            vim.api.nvim_create_autocmd("BufWritePre", {
                buffer = bufnr,
                callback = function()
                    vim.lsp.buf.format({async = false})
                end
            })
        end



        local lspconfig = require("lspconfig")
        require("mason").setup()


        vim.filetype.add({
          pattern = {
            [".*%.marko"] = "marko",
          },
          extension = {
              marko = "html"
          }
        })

        vim.lsp.config("ts_ls", {
            capabilities = capabilities,
            on_attach = on_attach,
            filetypes = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact', 'tsx', 'jsx' },
        })

        vim.lsp.config("clangd", {
            capabilities = capabilities,
            on_attach = on_attach
        })

        
        vim.lsp.config("vue_ls", {
            capabilities = capabilities,
            on_attach = on_attach
        })

        
        vim.lsp.config("marko-js", {
            capabilities = capabilities,
            -- on_attach = on_attach
        })

        

                
        vim.lsp.enable("ts_ls")
        vim.lsp.enable("vue_ls")
        vim.lsp.enable("marko-js")

        -- vim.lsp.config("astro",{
        --     init_options = {
        --       typescript = {
        --         tsdk = "/home/stiratto/.local/share/pnpm/global/5/node_modules/typescript/lib", 
        --       },
        --     },
        --     capabilities = capabilities,
        --     on_attach = on_attach
        --
        -- })


    end
}
