return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
    },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup()

      local conf = require("telescope.config").values
      local pickers = require("telescope.pickers")
      local finders = require("telescope.finders")
      local actions = require("telescope.actions")
      local action_state = require("telescope.actions.state")

      local function harpoon_telescope()
        local items = harpoon:list().items
        local file_paths = {}

        for _, item in ipairs(items) do
          table.insert(file_paths, item.value)
        end

        pickers
          .new({}, {
            prompt_title = "Harpoon Files",
            finder = finders.new_table({
              results = file_paths,
            }),
            previewer = conf.file_previewer({}),
            sorter = conf.generic_sorter({}),

            attach_mappings = function(prompt_bufnr, map)
              actions.select_default:replace(function()
                local selection = action_state.get_selected_entry()
                actions.close(prompt_bufnr)

                if not selection then
                  return
                end

                vim.cmd.edit(vim.fn.fnameescape(selection[1]))
              end)

              local function delete_selected()
                local selection = action_state.get_selected_entry()

                if not selection then
                  return
                end

                harpoon:list():remove_at(selection.index)
                actions.close(prompt_bufnr)
                harpoon_telescope()
              end

              map("n", "d", delete_selected)
              map("i", "<C-d>", delete_selected)

              return true
            end,
          })
          :find()
      end

      -- Add current file to Harpoon
      vim.keymap.set("n", "<leader>a", function()
        harpoon:list():add()
      end, { desc = "Harpoon add file" })

      -- Open Harpoon list with Telescope
      vim.keymap.set("n", "<leader>fl", function()
        harpoon_telescope()
      end, { desc = "Harpoon file list" })

      -- Optional old shortcut
      vim.keymap.set("n", "<leader>h", function()
        harpoon_telescope()
      end, { desc = "Harpoon file list" })

      -- Jump directly to Harpoon files
      vim.keymap.set("n", "<leader>1", function()
        harpoon:list():select(1)
      end, { desc = "Harpoon file 1" })

      vim.keymap.set("n", "<leader>2", function()
        harpoon:list():select(2)
      end, { desc = "Harpoon file 2" })

      vim.keymap.set("n", "<leader>3", function()
        harpoon:list():select(3)
      end, { desc = "Harpoon file 3" })

      vim.keymap.set("n", "<leader>4", function()
        harpoon:list():select(4)
      end, { desc = "Harpoon file 4" })

      -- Navigate Harpoon files
      vim.keymap.set("n", "<leader>n", function()
        harpoon:list():next()
      end, { desc = "Harpoon next" })

      vim.keymap.set("n", "<leader>p", function()
        harpoon:list():prev()
      end, { desc = "Harpoon previous" })
    end,
  },
}
