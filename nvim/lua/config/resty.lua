vim.api.nvim_create_autocmd("FileType", {
    pattern = "http",
    callback = function(ev)
        local map = vim.keymap.set
        map('n', '<Leader>rr','<cmd>Resty run<CR>', { 
            buffer = ev.buf,
            desc = "Run request"})
        map('n', '<Leader>rl','<cmd>Resty last<CR>', { 
            buffer = ev.buf,
            desc = "Run Last request"})
    end
})
