-- Markdown preview, used only as a split preview (<leader>ms).

return {
  {
    "OXY2DEV/markview.nvim",
    lazy = false,

    config = function()
      local presets = require("markview.presets")

      require("markview").setup({
        preview = {
          enable = false,
          icon_provider = "internal",
          max_buf_lines = 1000,
        },

        markdown = {
          headings = presets.headings.marker,
        },
      })

      vim.keymap.set("n", "<leader>mp", "<CMD>Markview<CR>", {
        desc = "Toggle Markdown rendering",
      })

      vim.keymap.set("n", "<leader>ms", "<CMD>Markview splitToggle<CR>", {
        desc = "Toggle Markdown split preview",
      })
    end,
  },
}
