return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    local telescope = require("telescope")
    local builtin = require("telescope.builtin")

    telescope.setup({
      defaults = {
        path_display = { "smart" },
        borderchars = {
          "─", "│", "─", "│",
          "┌", "┐", "┘", "└",
        },
      },
    })

    pcall(telescope.load_extension, "fzf")

    vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "Search files" })
    vim.keymap.set("n", "<leader>sg", builtin.live_grep,  { desc = "Search grep" })
    vim.keymap.set("n", "<leader>sb", builtin.buffers,    { desc = "Search buffers" })
    vim.keymap.set("n", "<leader>sh", builtin.help_tags,  { desc = "Search help" })
    vim.keymap.set("n", "<leader>sr", builtin.oldfiles,   { desc = "Search recent files" })
  end,
}
