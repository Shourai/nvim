---@type vim.lsp.Config
return {
  -- In before_init, so SchemaStore only loads when a JSON file is opened
  before_init = function(_, config)
    config.settings = vim.tbl_deep_extend("force", config.settings or {}, {
      json = { schemas = require("schemastore").json.schemas(), validate = { enable = true } },
    })
  end,
}
