return {
  {
    "goolord/alpha-nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = {
        "                                                     ",
        "                                                     ",
        "   ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
        "   ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
        "   ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
        "   ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
        "   ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
        "   ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
        "                                                     ",
        "             Code chamber ready. Choose your weapon. ",
        "                                                     ",
      }

      dashboard.section.buttons.val = {
        dashboard.button("f", "󰈞  Find file", ":Telescope find_files<CR>"),
        dashboard.button("r", "󰄉  Recent files", ":Telescope oldfiles<CR>"),
        dashboard.button("g", "󰱼  Live grep", ":Telescope live_grep<CR>"),
        dashboard.button("e", "󰙅  File explorer", ":NvimTreeToggle<CR>"),
        dashboard.button("h", "󱡀  Harpoon list", ":lua require('harpoon').ui:toggle_quick_menu(require('harpoon'):list())<CR>"),
        dashboard.button("q", "󰅚  Quit", ":qa<CR>"),
      }

      dashboard.section.footer.val = {
        "",
        "Leader keys are loaded. Telescope is awake. Treesitter is watching.",
      }

      dashboard.config.layout = {
        { type = "padding", val = 3 },
        dashboard.section.header,
        { type = "padding", val = 2 },
        dashboard.section.buttons,
        { type = "padding", val = 1 },
        dashboard.section.footer,
      }

      alpha.setup(dashboard.config)
    end,
  },
}
