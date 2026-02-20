-- load defaults i.e lua_lsp
require("nvchad.configs.lspconfig").defaults()

local lspconfig = require "lspconfig"

-- EXAMPLE
local servers = { "html", "cssls", "pyright", "ts_ls" }
local nvlsp = require "nvchad.configs.lspconfig"

-- lsps with default config
for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }
end

-- configuring single server, example: typescript
-- lspconfig.ts_ls.setup {
--   on_attach = nvlsp.on_attach,
--   on_init = nvlsp.on_init,
--   capabilities = nvlsp.capabilities,
-- }
--
--lspconfig.ts_ls.setup({})

-- feature is deprecatedm i have no idea whats going on with this one. Apparently require lspconfig is deprecated, but changing
-- to vim.lsp.config["lspconfig"] doesnt solve the problem

--require("lsp-format").setup {}

--local on_attach = function(client, bufnr)
   -- require("lsp-format").on_attach(client, bufnr)

    -- ... custom code ...
--end
--require("lspconfig").gopls.setup { on_attach = on_attach }
