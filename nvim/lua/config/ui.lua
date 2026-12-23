require('colorizer').setup({})
require('dropbar').setup()

local wk = require('which-key')


wk.setup()
wk.add({
    { "<leader>g", group = "Git", icon = "󰊢" },
    { "<leader>s", group = "Sessions", icon = "󰅧" },
    { "<leader>l", group = "LSP", icon = "󰌗" },
    { "<leader>d", group = "DAP", icon = "󰃤" },
})
vim.api.nvim_set_hl(0, "WhichKeyIcon", {
    underline = false,
    undercurl = false,
})
