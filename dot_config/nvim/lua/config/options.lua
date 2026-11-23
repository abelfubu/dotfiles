vim.o.number = true
vim.o.relativenumber = false
vim.o.signcolumn = "yes"
vim.o.termguicolors = true
vim.o.wrap = false

vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.swapfile = false
vim.g.mapleader = " "
vim.o.winborder = "rounded"
vim.o.clipboard = "unnamedplus"
-- local osc52 = require "vim.ui.clipboard.osc52"
-- vim.g.clipboard = {
--   name = "OSC 52 (copy only)",
--   copy = {
--     ["+"] = osc52.copy "+",
--     ["*"] = osc52.copy "*",
--   },
--   paste = {
--     ["+"] = function() return { {}, "v" } end,
--     ["*"] = function() return { {}, "v" } end,
--   },
--   cache_enabled = true,
-- }
vim.o.incsearch = true
vim.o.showmode = false
vim.opt.cmdheight = 0
vim.opt.laststatus = 3
vim.opt.undofile = true
vim.opt.autoread = true
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8
vim.opt.fillchars:append { diff = "╱", eob = " " }
vim.opt.diffopt:remove "linematch:40"

vim.g.have_nerd_font = true

if vim.fn.has "win32" == 1 or vim.fn.has "win64" == 1 then
  vim.o.shell = "pwsh"
  vim.o.shellcmdflag = "-NoLogo -ExecutionPolicy RemoteSigned -Command"
  vim.o.shellquote = ""
  vim.o.shellxquote = ""
end
