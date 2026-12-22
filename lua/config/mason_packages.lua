-- Every tool this config uses (Mason package names). :MasonInstallAll installs them
-- (lua/plugins/mason.lua) and :checkhealth config reports the missing ones (lua/config/health.lua).
-- Keep in sync with lua/config/lsp.lua, lua/plugins/conform.lua and lua/plugins/nvim-lint.lua.
return {
  "ansible-language-server",
  "ansible-lint",
  "bash-language-server",
  "docker-language-server",
  "json-lsp",
  "lua-language-server",
  "markdownlint-cli2",
  "marksman",
  "prettier",
  "pyright",
  "ruff",
  "shellcheck",
  "shfmt",
  "tflint",
  "tofu-ls",
  "tombi",
  "typescript-language-server",
  "yaml-language-server",
  "yamllint",
}
