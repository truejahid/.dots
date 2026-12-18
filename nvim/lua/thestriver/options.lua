-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- See `:help 'guicursor'`
vim.opt.guicursor = ""

-- Line numbers and gutter
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 4
vim.opt.signcolumn = "yes"

-- Tabs and indentation
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- See `:help 'clipboard'`
vim.opt.clipboard:append("unnamedplus")

-- Enable undo/redo changes even after closing and reopening a file
vim.opt.undofile = true
vim.opt.swapfile = false

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- See `:help 'wrap'`
vim.opt.wrap = false

-- See `:help 'fillchars'`
vim.opt.fillchars:append({ eob = " " })

-- See `:help 'statusline'`
vim.opt.statusline = " %<%t %h%m%r %{get(b:,'gitsigns_head','')} %{get(b:,'gitsigns_status','')}%=%-14.(%l,%c%V%) %p%% "

-- See `:help 'scrolloff'` and `:help 'sidescrolloff'`
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- See `:help 'cursorline'` and `:help 'cursorlineopt'`
vim.opt.cursorline = true
vim.opt.cursorlineopt = "line"
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "CursorLineSign", { link = "SignColumn" })
  end,
})

-- Highlight when yanking (copying) text
-- See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = "Highlight text briefly on yank",
  group = vim.api.nvim_create_augroup("YankHighlight", { clear = true }),
  callback = function()
    vim.hl.hl_op({
      higroup = "IncSearch",
      timeout = 200,
    })
  end,
})

-- Netrw settings
vim.g.netrw_banner = 0 -- Hide the top help banner
vim.g.netrw_bufsettings = 'noma nomod nu rnu nobl nowrap ro' -- Enable relative line numbers

-- Hide trailing '/' on folders in netrw
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'netrw',
  callback = function()
    vim.opt_local.conceallevel = 2
    vim.opt_local.concealcursor = 'nvic'
    vim.fn.matchadd('Conceal', [[/\ze\s*$]], 10, -1, { conceal = '' })
  end,
})

-- Refresh statusline immediately when gitsigns updates
vim.api.nvim_create_autocmd('User', { pattern = 'GitSignsUpdate', command = 'redrawstatus', })

-- Ensure consistent padding around floating window titles
local open_win = vim.api.nvim_open_win
vim.api.nvim_open_win = function(b, e, cfg)
  if type(cfg.title) == "string" and cfg.title ~= "" then
    cfg.title = " " .. vim.trim(cfg.title) .. " "
  end
  return open_win(b, e, cfg)
end
