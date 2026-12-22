return {
  "stevearc/conform.nvim",
  event = "BufWritePre", -- formatting only happens on save
  cmd = "ConformInfo",
  keys = {
    -- Async with a long timeout, so it also works for slow formatters (ansible-lint)
    {
      "<leader>cf",
      function() require("conform").format({ async = true, lsp_format = "fallback", timeout_ms = 30000 }) end,
      desc = "Format this file",
    },
  },
  opts = {
    -- Filetypes not listed (Python, Lua) are formatted by their LSP
    formatters_by_ft = {
      -- yaml.ansible buffers match "ansible" before "yaml", so they get ansible-lint, not prettier
      ansible = { "ansible-lint" },
      css = { "prettier" },
      html = { "prettier" },
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      json = { "prettier" },
      jsonc = { "prettier" },
      markdown = { "prettier" },
      sh = { "shfmt" },
      -- "never": without tofu installed, skip quietly instead of asking the language server
      terraform = { "tofu_fmt", lsp_format = "never" },
      ["terraform-vars"] = { "tofu_fmt", lsp_format = "never" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      yaml = { "prettier" },
    },
    -- Format on :w (and :q via autowriteall). Autosaves set b:autosaving and are skipped,
    -- see lua/config/autocommands.lua. Ansible is skipped too: ansible-lint takes about 2 s and
    -- rewrites tasks (shell becomes command), so it only runs on <leader>cf.
    format_on_save = function(bufnr)
      if vim.b[bufnr].autosaving or vim.bo[bufnr].filetype == "yaml.ansible" then
        return nil
      end
      return { lsp_format = "fallback", timeout_ms = 1000 }
    end,
  }
}
