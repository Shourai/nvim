-- :checkhealth config (also part of a full :checkhealth)
local M = {}

function M.check()
  vim.health.start("Mason packages")

  local ok, registry = pcall(require, "mason-registry")
  if not ok then
    vim.health.error("mason.nvim is not loaded", { "Run :Lazy and check mason.nvim" })
    return
  end

  local packages = require("config.mason_packages")
  local missing = vim.tbl_filter(function(name)
    return not registry.is_installed(name)
  end, packages)

  if #missing == 0 then
    vim.health.ok(("All %d packages are installed"):format(#packages))
  else
    vim.health.error(
      ("%d of %d packages are not installed: %s"):format(#missing, #packages, table.concat(missing, ", ")),
      { "Run :MasonInstallAll" }
    )
  end
end

return M
