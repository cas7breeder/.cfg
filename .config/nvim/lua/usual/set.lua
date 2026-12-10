vim.opt.termguicolors = true
vim.opt.guicursor = ""

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.clipboard = "unnamedplus"

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"

-- TODO replace with:
--vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"

vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.scrolloff = 4
vim.opt.signcolumn = "yes"

vim.opt.updatetime = 50

-- Hide the command line row when it is not in use. The experimental ui2
-- message layer shows messages in a floating window instead of forcing
-- "Press ENTER" prompts, which cmdheight=0 otherwise triggers often.
vim.opt.cmdheight = 0
require("vim._core.ui2").enable({ msg = { targets = "msg" } })

-- ?
--vim.opt.isfname:append("@-@")
--vim.opt.colorcolumn = "80"
