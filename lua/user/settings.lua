vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.opt.guicursor = {
  "n-v-c:block",                -- Normal, Visual, Command line: Block cursor
  "i-ci-ve:ver25",               -- Insert, Command-line Insert, Visual-select: Vertical bar (25% width)
  "r-cr:hor20",                 -- Replace, Command-line Replace: Horizontal bar (20% height)
  "o:hor50",                    -- Operator-pending: Horizontal bar (50% height)
  "a:blinkwait700-blinkoff400-blinkon250", -- Enable blinking across all modes
}
vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.smartcase = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 20
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50
vim.opt.conceallevel = 2

vim.opt.termguicolors = true

-- Disable terminal flow control so <C-s> works in Neovim
vim.cmd("silent !stty -ixon")

