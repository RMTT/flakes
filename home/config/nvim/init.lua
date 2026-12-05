local utility = require('utility')

---- Options ----
vim.o.mouse = 'a'
vim.o.smartindent = true
vim.o.autoindent = true
vim.o.cindent = true
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.shiftround = true
vim.o.autowriteall = true
vim.o.report = 0
vim.o.number = true
vim.o.secure = true
vim.o.exrc = true

vim.o.backup = true
vim.o.backupdir = vim.fn.stdpath('data') .. '/backup'
vim.o.backupext = '-nvimbak'

vim.o.undofile = true
vim.o.undodir = vim.fn.stdpath('data') .. '/undo'

vim.o.updatecount = 100
vim.o.directory = vim.fn.stdpath('data') .. '/swap'

vim.o.shadafile = "NONE"

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.o.termguicolors = true

-- make sure the dir is exist
utility.mkdir(vim.o.backupdir)
utility.mkdir(vim.o.undodir)
utility.mkdir(vim.o.directory)
utility.mkdir(vim.fn.stdpath('data') .. '/shada')

vim.o.encoding = 'utf-8'

vim.o.completeopt = "menu,menuone,noselect"

-- enable border for floating windows
vim.o.winborder = "rounded"

-- auto-reload files when modified externally
vim.o.autoread = true
vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "CursorHoldI", "FocusGained" }, {
    command = "if mode() != 'c' | checktime | endif",
    pattern = { "*" },
})

-- enable ui2
vim.o.cmdheight = 0
require('vim._core.ui2').enable({
    enable = true,
    msg = {
        targets = 'msg',

        cmd = {
            height = 0.5,
        },

        msg = {
            height = 0.5,
            timeout = 4000,
        },

        dialog = {
            height = 0.5,
        },
    },
})

-- setup treesitter folding
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldtext = ""

if vim.g.neovide then
    require('neovide')
end

require('mapping')
require('lsp')
require('mypack').init()
