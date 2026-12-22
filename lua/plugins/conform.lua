return {
  "stevearc/conform.nvim",
  event = "BufWritePre", -- formatting only happens on save
  cmd = "ConformInfo",
  keys = {
    -- Async with a long timeout, so it also works for slow formatters (ansible-lint)
    {
      "<leader>cf",
      function() require("conform").format({ async = true, timeout_ms = 30000 }) end,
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
    -- Set here, not in the format calls: options passed to a call override the per-filetype "never"
    default_format_opts = { lsp_format = "fallback" },
    -- Format on :w (and :q via autowriteall). Autosaves set b:autosaving and are skipped,
    -- see lua/config/autocommands.lua. Ansible is skipped too: ansible-lint takes about 2 s and
    -- rewrites tasks (shell becomes command), so it only runs on <leader>cf.
    format_on_save = function(bufnr)
      if vim.b[bufnr].autosaving or vim.bo[bufnr].filetype == "yaml.ansible" then
        return nil
      end
      -- Without tofu, skip silently instead of warning on every save that no formatter is available
      if vim.bo[bufnr].filetype:match("^terraform") and vim.fn.executable("tofu") == 0 then
        return nil
      end
      return { timeout_ms = 1000 }
    end,
  }
}
