return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Uses project-local node_modules/.bin/oxlint (e.g. avtoolz)
        oxlint = { mason = false },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "css",
      },
    },
  },
}
