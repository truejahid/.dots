return {
  "bluz71/vim-moonfly-colors",
  name = "moonfly",
  lazy = false,
  priority = 1000,
  config = function()
    vim.g.moonflyTransparent = true
    vim.g.moonflyNormalFloat = true
    vim.o.winborder          = "rounded"
    vim.g.moonflyNormalPmenu = true
    vim.o.pumborder          = "rounded"
    vim.g.moonflyItalics     = false

    vim.cmd.colorscheme("moonfly")

    vim.api.nvim_set_hl(0, "BlinkCmpDocBorder",           { link = "FloatBorder" })
    vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder",          { link = "FloatBorder" })
    vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { link = "FloatBorder" })
    vim.api.nvim_set_hl(0, "TelescopeSelection",          { link = "CursorLine"  })
    vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection",       { link = "CursorLine"  })

    vim.api.nvim_set_hl(0, "FloatTitle",   { link = "TelescopeTitle" })
    vim.api.nvim_set_hl(0, "LspInfoTitle", { link = "TelescopeTitle" })
  end,
}
