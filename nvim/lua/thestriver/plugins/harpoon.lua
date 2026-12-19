return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
  config = function()
    local harpoon = require("harpoon")
    harpoon:setup()

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "harpoon",
      callback = function()
        vim.wo.cursorline = true
        vim.wo.winhighlight = "Normal:Normal,FloatBorder:TelescopeBorder,FloatTitle:TelescopeTitle"
      end,
    })

    local config = require("telescope.config").values
    local function open_harpoon_telescope(harpoon_files)
      local file_paths = {}
      for _, item in ipairs(harpoon_files.items) do
        table.insert(file_paths, item.value)
      end
      require("telescope.pickers").new({}, {
        prompt_title = "Harpoon",
        finder = require("telescope.finders").new_table({ results = file_paths }),
        previewer = config.file_previewer({}),
        sorter = config.generic_sorter({}),
      }):find()
    end

    vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon add file" })
    vim.keymap.set("n", "<leader>sm", function() open_harpoon_telescope(harpoon:list()) end, { desc = "Search marks" })
    vim.keymap.set("n", "<C-e>", function()
      harpoon.ui:toggle_quick_menu(harpoon:list(), {
        title = " Harpoon ",
        border = "rounded",
        title_pos = "center",
      })
    end, { desc = "Harpoon menu" })

    vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end, { desc = "Harpoon file 1" })
    vim.keymap.set("n", "<C-j>", function() harpoon:list():select(2) end, { desc = "Harpoon file 2" })
    vim.keymap.set("n", "<C-k>", function() harpoon:list():select(3) end, { desc = "Harpoon file 3" })
    vim.keymap.set("n", "<C-l>", function() harpoon:list():select(4) end, { desc = "Harpoon file 4" })
  end,
}
