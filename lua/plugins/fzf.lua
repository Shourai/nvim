-- Fuzzy finder. Loads on the first :FzfLua or picker key, not at startup.
return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- file icons
  cmd = "FzfLua",
  init = function()
    -- Show vim.ui.select lists (code actions, LSP choices) in fzf-lua. The stub loads
    -- fzf-lua on the first list, which then replaces it with its own vim.ui.select.
    ---@diagnostic disable-next-line: duplicate-set-field
    vim.ui.select = function(...)
      require("fzf-lua").register_ui_select()
      return vim.ui.select(...)
    end
  end,
  keys = {
    { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
    { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Find buffers" },
    { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Live grep" },
    { "<leader>ft", "<cmd>FzfLua builtin<cr>", desc = "All fzf-lua pickers" },
    { "<leader>fr", "<cmd>FzfLua resume<cr>", desc = "Resume the last picker" },
    { "<leader>fs", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Symbols in this file" },
    { "<leader>fd", "<cmd>FzfLua diagnostics_document<cr>", desc = "Diagnostics in this file" },
    { "<leader>fo", "<cmd>FzfLua oldfiles<cr>", desc = "Recently opened files" },
    { "<leader>fh", "<cmd>FzfLua helptags<cr>", desc = "Help pages" },
  },
  opts = {},
}
