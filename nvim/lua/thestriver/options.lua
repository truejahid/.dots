vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.guicursor = ""

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 4
vim.opt.signcolumn = "yes"

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.clipboard:append("unnamedplus")

vim.opt.undofile = true
vim.opt.swapfile = false

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.wrap = false

vim.opt.fillchars:append({ eob = " " })

vim.opt.statusline = " %<%t %h%m%r %{get(b:,'gitsigns_head','')} %{get(b:,'gitsigns_status','')}%=%-14.(%l,%c%V%) %p%% "

vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

vim.opt.cursorline = true
vim.opt.cursorlineopt = "line"
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "CursorLineSign", { link = "SignColumn" })
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight text briefly on yank",
  group = vim.api.nvim_create_augroup("YankHighlight", { clear = true }),
  callback = function()
    vim.hl.hl_op({
      higroup = "IncSearch",
      timeout = 200,
    })
  end,
})

vim.g.netrw_banner = 0
vim.g.netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro"

vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function()
    vim.opt_local.conceallevel = 2
    vim.opt_local.concealcursor = "nvic"
    vim.fn.matchadd("Conceal", [[/\ze\s*$]], 10, -1, { conceal = "" })
  end,
})

vim.api.nvim_create_autocmd("User", { pattern = "GitSignsUpdate", command = "redrawstatus" })
