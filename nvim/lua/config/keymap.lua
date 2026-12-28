local map = vim.keymap.set

map('i', '<C-Space>', function()  vim.lsp.completion.get() end)
map('n', '<Leader>e','<cmd>NvimTreeToggle<CR>', { desc = "Explorer"})
map('n', '<Leader>sn', function()  MiniSessions.write(MiniInput.get()) end, { desc = "Save Session"})
map('n', '<Leader>sr', function()  MiniSessions.read(MiniInput.get()) end, { desc = "Read Session"})
map('n', '<Leader>ss', function()  MiniSessions.select() end, { desc = "Select Session"})
map('n', '<Leader>sd', function()  MiniSessions.delete(MiniInput.get()) end, { desc = "Delete Session"})
map('n', '<Leader>sl', function()  MiniSessions.get_latest() end, { desc = "Last Session"})

-- Git
map('n', '<Leader>gs','<cmd>Git status<CR>', { desc = "Git Status"})
map('n', '<Leader>gd','<cmd>DiffViewOpen<CR>', { desc = "Git Diff"})
map('n', '<Leader>gc','<cmd>Git commit<CR>', { desc = "Git Commit"})

-- Terminal
map('n', '<Leader>t','<cmd>ToggleTerm<CR>', { desc = "Terminal"})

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

-- FzfLua
map('n', '<Leader>f', function()  FzfLua.files() end, { desc = "Files"})
map('n', '<Leader>/', function()  FzfLua.live_grep() end, { desc = "Grep"})
map('n', '<Leader>,', '<cmd>FzfLua<CR>', { desc = "FzfLua"})

-- Trouble

-- LSP
map('n', '<Leader>la', function()  FzfLua.lsp_code_actions() end, { desc = "Lsp Code Actions"})
map('n', '<Leader>ls', function()  FzfLua.lsp_document_symbols() end, { desc = "Lsp Symbols"})
map('n', '<Leader>lw', function()  FzfLua.lsp_workspace_symbols() end, { desc = "Lsp Workspace Symbols"})
map('n', '<Leader>lr', function()  FzfLua.lsp_references() end, { desc = "Lsp References"})
map('n', '<Leader>ld', function()  FzfLua.lsp_definitions() end, { desc = "Lsp Definitions"})
map('n', '<Leader>lD', function()  FzfLua.lsp_declarations() end, { desc = "Lsp Declarations"})
map('n', '<Leader>lx', '<cmd>Trouble diagnostics toggle<CR>', { desc = "Diagnostics (Trouble)"})
map('n', '<Leader>lX', '<cmd>Trouble diagnostics toggle filter.buf=0<CR>', { desc = "Buffer Diagnostics (Trouble)"})
