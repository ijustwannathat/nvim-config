return {
  "saecki/crates.nvim",
  tag = "stable",
  config = function()
    require("crates").setup()
  end,
  "simrat39/rust-tools.nvim",
  "neovim/nvim-lspconfig",
  "mfussenegger/nvim-dap",
  "nvim-lua/plenary.nvim",
}
