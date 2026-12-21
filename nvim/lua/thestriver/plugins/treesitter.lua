return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local parsers = {
      "bash",
      "c",
      "css",
      "html",
      "json",
      "lua",
      "markdown",
      "markdown_inline",
      "python",
      "query",
      "toml",
      "vim",
      "vimdoc",
    }
    require("nvim-treesitter").install(parsers)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "sh",
        "c",
        "css",
        "html",
        "json",
        "lua",
        "markdown",
        "python",
        "query",
        "toml",
        "vim",
        "help",
      },
      callback = function()
        vim.treesitter.start()
      end,
    })
  end,
}
