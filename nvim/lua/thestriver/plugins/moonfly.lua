return {
  "bluz71/vim-moonfly-colors",
  name = "moonfly",
  lazy = false,
  priority = 1000,
  config = function()
    vim.g.moonflyTransparent = true
    vim.g.moonflyItalics     = false
    vim.g.moonflyNormalFloat = true
    vim.g.moonflyNormalPmenu = true
    vim.o.winborder          = "single"
    vim.o.pumborder          = "single"

    vim.cmd.colorscheme("moonfly")

    vim.api.nvim_set_hl(0, "BlinkCmpDocBorder",           { link = "FloatBorder" })
    vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder",          { link = "FloatBorder" })
    vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { link = "FloatBorder" })

    vim.api.nvim_set_hl(0, "CursorLineSign", { link = "SignColumn" })

    vim.api.nvim_set_hl(0, "TelescopeSelection",    { link = "CursorLine"  })
    vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { link = "CursorLine"  })

    vim.api.nvim_set_hl(0, "FloatTitle",   { link = "TelescopeTitle" })
    vim.api.nvim_set_hl(0, "LspInfoTitle", { link = "TelescopeTitle" })

    vim.api.nvim_set_hl(0, "TelescopeSelectionCaret", {
      bg = vim.api.nvim_get_hl(0, { name = "CursorLine" }).bg,
      update = true,
    })
  end,
}
