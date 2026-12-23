local map = vim.keymap.set

map('i', '<C-Space>', function()  vim.lsp.completion.get() end)
map('n', '<Leader>e','<cmd>NvimTreeToggle<CR>', { desc = "Explorer"})
map('n', '<Leader>sn', function()  MiniSessions.write(MiniInput.get()) end, { desc = "Save Session"})
map('n', '<Leader>sr', function()  MiniSessions.read(MiniInput.get()) end, { desc = "Read Session"})
map('n', '<Leader>ss', function()  MiniSessions.select() end, { desc = "Select Session"})
map('n', '<Leader>sd', function()  MiniSessions.delete(MiniInput.get()) end, { desc = "Delete Session"})
map('n', '<Leader>sl', function()  MiniSessions.get_latest() end, { desc = "Last Session"})

-- Git
map('n', '<Leader>gs','<cmd>Git status<CR>', { desc = "Git status"})
map('n', '<Leader>gd','<cmd>Git diff<CR>', { desc = "Git status"})

-- Terminal
map('n', '<Leader>t','<cmd>term<CR>', { desc = "Terminal"})

-- Dap
map('n', '<Leader>dt','<cmd>DapToggleBreakpoint<CR>', { desc = "Dap Toggle Breakpoint"})
map('n', '<Leader>dC','<cmd>DapClearBreakpoints<CR>', { desc = "Dap Clear Breakpoints"})
map('n', '<Leader>dc','<cmd>DapContinue<CR>', { desc = "Dap Continue"})
map('n', '<Leader>di','<cmd>DapStepInto<CR>', { desc = "Dap Step Into"})
map('n', '<Leader>do','<cmd>DapStepOut<CR>', { desc = "Dap Step Out"})
map('n', '<Leader>dO','<cmd>DapStepOver<CR>', { desc = "Dap Step Over"})
map('n', '<Leader>dr','<cmd>DapRerun<CR>', { desc = "Dap Rerun"})
map('n', '<Leader>dT','<cmd>DapTerminate<CR>', { desc = "Dap Terminate"})
map('n', '<Leader>dn','<cmd>DapNew<CR>', { desc = "Dap New"})
map('n', '<Leader>da',function() require('dapui').open() end, { desc = "DapUI Open"})
map('n', '<Leader>df',function() require('dapui').close() end, { desc = "DapUI Close"})

-- Buffer
map('n', '<Leader>c','<cmd>bdelete<CR>', { desc = "Close"})
map('n', '<Leader>w','<cmd>w<CR>', { desc = "Save"})
