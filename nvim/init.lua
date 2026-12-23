vim.g.mapleader=" "

vim.o.termguicolors=true

vim.o.tabstop=4
vim.o.softtabstop=4
vim.o.shiftwidth=4

vim.o.expandtab=true
vim.o.smartindent=true
vim.o.autoindent=true

vim.o.scrolloff=8

vim.o.number=true
vim.o.relativenumber=true
vim.o.cursorline=true
vim.o.signcolumn="yes"

vim.diagnostic.config({ visual_text = true })

vim.pack.add({
    { src = 'https://github.com/oskarnurm/koda.nvim', version = 'main' },
    { src = 'https://github.com/catgoose/nvim-colorizer.lua', version = 'master' },    
    { src = 'https://github.com/nvim-mini/mini.nvim', version = 'stable' },
    { src = 'https://github.com/folke/which-key.nvim', version = 'main' },
    { src = 'https://github.com/Bekaboo/dropbar.nvim', version = 'master' },
    { src = 'https://github.com/nvim-tree/nvim-tree.lua', version = 'master' },
    { src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim', version = 'main' },    
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },    
    { src = 'https://github.com/nvim-lua/plenary.nvim', version = 'master' },    
    { src = 'https://github.com/lima1909/resty.nvim', version = 'main' },    
    { src = 'https://github.com/ray-x/go.nvim', version = 'master' },    
    { src = 'https://github.com/ray-x/guihua.lua', version = 'master' },    
    { src = 'https://github.com/mfussenegger/nvim-dap', version = 'master' },    
    { src = 'https://github.com/rcarriga/nvim-dap-ui', version = 'master' },    
    { src = 'https://github.com/nvim-neotest/nvim-nio', version = 'master' },    
})

require('config.golang')
require('config.mini')
require('config.ui')
require('config.languages')
require('config.tools')
require('config.markdown')
require('config.keymap')
require('config.completion')
require('config.dap')
require('config.resty')

vim.cmd("colorscheme koda")

vim.lsp.enable({ "clangd" , "typescript-language-server", "texlab" })
