-- Entry point: loads the modules in lua/config/ in order.
-- Order matters:
--   settings first: <leader> must be set before lazy.nvim creates plugin keymaps
--   lazy before lsp: puts nvim-lspconfig's lsp/*.lua on the runtimepath for vim.lsp.enable()
-- The Python runner keys are set per buffer in after/ftplugin/python.lua.
if vim.fn.has("nvim-0.13") == 0 then
  vim.api.nvim_echo({ { "This config needs Neovim 0.13 or newer; starting without it.", "WarningMsg" } }, true, {})
  return
end

require("config.settings")
require("config.filetypes")
require("config.keymappings")
require("config.lazy")
require("config.lsp")
require("config.autocommands")
