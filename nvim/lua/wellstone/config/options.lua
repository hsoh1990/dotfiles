vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.autoread = true
vim.opt.showmode = false
vim.opt.cmdheight = 0

-- 접기: 파일은 전부 펼친 채로 열고, 접힌 줄은 `{...}` 모양으로 보여준다
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldtext = "v:lua.require'wellstone.utils.foldtext'.get()"
vim.opt.fillchars = { fold = " ", foldopen = "▾", foldclose = "▸" }
