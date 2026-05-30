return {
    "nvim-treesitter/nvim-treesitter",
    main = 'nvim-treesitter.config', -- Sets main module to use for opts
    config = function()
        require("nvim-treesitter.config").setup({
            ensure_installed = { "javascript", "typescript", "tsx", "lua" , "html"}, 
           
              highlight = {
                enable = true,
                disable = { "marko" },
              },
            indent = {
                enable = true, 
            },
        })
    end
}
