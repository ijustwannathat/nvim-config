require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "pyright", "ts_ls", "gopls", "rust", "clangd", "rust-analyzer" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers

-- require('lsp-format').setup {}
-- local on_attach = function(client, bufnr)
--     require("lsp-format").on_attach(client, bufnr)
--
--     -- ... custom code ...
-- end
-- vim.lsp.config["lspconfig"].gopls.setup { on_attach = on_attach }
