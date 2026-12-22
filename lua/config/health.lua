-- :checkhealth config (also part of a full :checkhealth)
local M = {}

-- External programs the config calls. Each entry lists alternatives (Ubuntu names fd "fdfind").
local required = {
  { "git" }, { "curl" }, { "tar" }, { "unzip" }, { "cc" }, { "tree-sitter" }, { "node" }, { "npm" }, { "python3" },
  { "fzf" }, { "rg" }, { "fd", "fdfind" }, { "lazygit" },
}
local optional = { { "tofu" }, { "tmux" } } -- not needed on every machine

local function check_executables()
  vim.health.start("External programs")
  local function found(names)
    return vim.iter(names):any(function(name) return vim.fn.executable(name) == 1 end)
  end
  for _, names in ipairs(required) do
    local label = table.concat(names, " / ")
    if found(names) then vim.health.ok(label) else vim.health.error(label .. " not found") end
  end
  for _, names in ipairs(optional) do
    local label = table.concat(names, " / ")
    if found(names) then vim.health.ok(label) else vim.health.info(label .. " not found (optional)") end
  end
end

function M.check()
  check_executables()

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
