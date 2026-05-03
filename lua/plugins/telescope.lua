return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")
      local actions = require("telescope.actions")

      telescope.setup({
        defaults = {
          mappings = {
            i = {
              ["<CR>"] = actions.select_default,
              ["<C-x>"] = actions.select_horizontal,
              ["<C-v>"] = actions.select_vertical,
              ["<C-t>"] = actions.select_tab,
            },
            n = {
              ["<CR>"] = actions.select_default,
              ["<C-x>"] = actions.select_horizontal,
              ["<C-v>"] = actions.select_vertical,
              ["<C-t>"] = actions.select_tab,
            },
          },
        },
      })

      vim.keymap.set("n", "<leader>ff", builtin.find_files, {
        desc = "Find files",
      })

      vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
        desc = "Find text",
      })

      vim.keymap.set("n", "<leader>fr", builtin.oldfiles, {
        desc = "Recent files",
      })

      vim.keymap.set("n", "<leader>fb", builtin.buffers, {
        desc = "Find buffers",
      })
    end,
  },
}
