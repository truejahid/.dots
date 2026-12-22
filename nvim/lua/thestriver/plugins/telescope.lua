return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },

  keys = {
    { "<leader>sf", "<cmd>Telescope find_files<cr>", desc = "Search Files" },
    { "<leader>sg", "<cmd>Telescope live_grep<cr>", desc = "Search Grep" },
    { "<leader>sb", "<cmd>Telescope buffers<cr>", desc = "Search Buffers" },
    { "<leader>sh", "<cmd>Telescope help_tags<cr>", desc = "Search Help" },
    { "<leader>sr", "<cmd>Telescope oldfiles<cr>", desc = "Search Recent Files" },
    {
      "<leader>s.",
      function()
        require("telescope.builtin").find_files({
          cwd = vim.fn.expand("~/.dots"),
        })
      end,
      desc = "Search Dot Files",
    }
  },

  config = function()
    require("telescope").setup({
      defaults = {
        path_display = { "smart" },
        borderchars = {
          "─", "│", "─", "│",
          "┌", "┐", "┘", "└",
        },
      },
      extensions = {
        fzf = {},
      },
    })

    pcall(require("telescope").load_extension, "fzf")
  end,
}
