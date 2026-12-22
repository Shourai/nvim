return {
  "mfussenegger/nvim-lint",
  -- BufReadPre loads the plugin before the file's BufReadPost, so the autocmd below still fires
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")

    -- Shell, JSON, Python, Terraform and Ansible are linted by their language servers
    lint.linters_by_ft = {
      markdown = { "markdownlint-cli2" },
      yaml = { "yamllint" },
      ["yaml.ansible"] = {}, -- ansible-lint (through ansiblels) already includes yamllint
    }

    -- The project's own config if it has one, else this repo's
    local function config_file(names, fallback)
      return function()
        local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(0))
        return vim.fs.find(names, { path = dir, upward = true, type = "file", follow = true })[1]
          or vim.fn.stdpath("config") .. "/cfg_linters/" .. fallback
      end
    end

    -- args replaces nvim-lint's defaults, so the stdin ("-") and output format flags must be repeated
    lint.linters["markdownlint-cli2"].args = {
      "--config",
      config_file({
        ".markdownlint-cli2.jsonc", ".markdownlint-cli2.yaml", ".markdownlint-cli2.cjs", ".markdownlint-cli2.mjs",
        ".markdownlint.jsonc", ".markdownlint.json", ".markdownlint.yaml", ".markdownlint.yml",
      }, "global.markdownlint.jsonc"),
      "-",
    }
    lint.linters.yamllint.args = {
      "--format", "parsable", "-c",
      config_file({ ".yamllint", ".yamllint.yaml", ".yamllint.yml" }, "yamllint.yaml"),
      "-",
    }

    vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
      group = vim.api.nvim_create_augroup("NvimLint", { clear = true }),
      callback = function()
        -- Runs the linters in linters_by_ft for the current filetype
        lint.try_lint()
      end,
    })
  end,
}
