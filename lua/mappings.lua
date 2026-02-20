require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
config = function()
  -- simple buffer
  local cmp = require "cmp"
  cmp.setup {
    sources = {
      {
        name = "buffer",
        option = {
          -- Options go into this table
        },
      },
    },
  }
  -- this does searching, much more convenient than before
  -- since i need to press <tab regardless>
  cmp.setup.cmdline(":", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = "path" },
    }, {
      {
        name = "cmdline",
        option = {
          ignore_cmds = { "Man", "!" },
        },
      },
    }),
  })
  cmp.setup {
    mapping = cmp.mapping.preset.insert {
      ["<CR>"] = cmp.mapping.confirm { select = true },
    },
    sources = {
      { name = "nvim_lsp" },
      { name = "buffer" },
    },
  }
end
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
