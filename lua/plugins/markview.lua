-- Markdown split preview (<leader>ms). Upstream advises against lazy-loading because an always-on
-- preview would appear late; here the preview only opens on request, so that doesn't apply.
return {
  "OXY2DEV/markview.nvim",
  cmd = "Markview",
  keys = {
    { "<leader>ms", "<cmd>Markview splitToggle<cr>", desc = "Toggle Markdown split preview", ft = "markdown" },
  },
  config = function()
    require("markview").setup({
      preview = { enable = false, icon_provider = "internal", max_buf_lines = 1000 },
      markdown = { headings = require("markview.presets").headings.marker },
    })
  end,
}
