return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    -- Files over 1.5 MB (or minified) get filetype "bigfile": no LSP, Treesitter or linting
    bigfile = { enabled = true },
    input = { enabled = true },
    lazygit = { enabled = true },
  },
  keys = {
    { "<leader>g", function() Snacks.lazygit() end, desc = "Lazygit" },
  }
}
