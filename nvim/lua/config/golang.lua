require('go').setup({  
    lsp_cfg = true,
    lsp_inlay_hints = {
        enable = true,
    },
})

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*.go",
    callback = function()
        require('go.format').goimports()
    end,
})



