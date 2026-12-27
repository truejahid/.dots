return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },

  keys = {
    {
      "<leader>a",
      function()
        require("harpoon"):list():add()
      end,
      desc = "Harpoon Add File",
    },
    {
      "<C-e>",
      function()
        local harpoon = require("harpoon")
        harpoon.ui:toggle_quick_menu(harpoon:list(), {
          title = " Harpoon ",
          border = "single",
          title_pos = "center",
        })
      end,
      desc = "Harpoon Menu",
    },
    {
      "<leader>sm",
      function()
        require("telescope").extensions.harpoon.marks({
          prompt_title = "Harpoon Marks",
        })
      end,
      desc = "Search Harpoon Marks",
    },
    {
      "<C-h>",
      function()
        require("harpoon"):list():select(1)
      end,
      desc = "Harpoon File 1",
    },
    {
      "<C-j>",
      function()
        require("harpoon"):list():select(2)
      end,
      desc = "Harpoon File 2",
    },
    {
      "<C-k>",
      function()
        require("harpoon"):list():select(3)
      end,
      desc = "Harpoon File 3",
    },
    {
      "<C-l>",
      function()
        require("harpoon"):list():select(4)
      end,
      desc = "Harpoon File 4",
    },
  },

  config = function()
    require("harpoon"):setup()
    require("telescope").load_extension("harpoon")

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "harpoon",
      callback = function()
        vim.wo.cursorline = true
        vim.wo.winhighlight = "Normal:Normal,FloatBorder:TelescopeBorder,FloatTitle:TelescopeTitle"
      end,
    })
  end,
}
