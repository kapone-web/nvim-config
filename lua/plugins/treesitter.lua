return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      require("nvim-treesitter").setup()

      require("nvim-treesitter").install({
        "lua",
        "vim",
        "vimdoc",
        "bash",
        "c",
        "cpp",
        "python",
        "javascript",
        "typescript",
        "html",
        "css",
        "json",
        "markdown",
        "markdown_inline",
      })

      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "lua",
          "vim",
          "bash",
          "c",
          "cpp",
          "python",
          "javascript",
          "typescript",
          "html",
          "css",
          "json",
          "markdown",
        },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
