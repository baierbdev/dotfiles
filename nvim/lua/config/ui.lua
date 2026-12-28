require('colorizer').setup({})
require('dropbar').setup()
require("noice").setup()
require("todo-comments").setup({
    signs = true, 
    sign_priority = 8, 
    keywords = {
        FIX = {
            icon = " ", 
            color = "error", 
            alt = { "FIXME", "BUG", "FIXIT", "ISSUE" },
        },
        TODO = { icon = " ", color = "info" },
        HACK = { icon = " ", color = "warning" },
        WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
        PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
        NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
        TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
    },
    search = {
        command = "rg",
        args = {
            "--color=never",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
        },
    },
})

require('which-key').setup()
require('which-key').add({
    { "<leader>g", group = "Git", icon = "󰊢" },
    { "<leader>s", group = "Sessions", icon = "󰅧" },
    { "<leader>l", group = "LSP", icon = "󰌗" },
    { "<leader>d", group = "DAP", icon = "󰃤" },
})

vim.api.nvim_set_hl(0, "WhichKeyIcon", {
    underline = false,
    undercurl = false,
})
require("nvim-dap-virtual-text").setup()
