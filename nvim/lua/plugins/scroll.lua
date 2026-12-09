return {
  {
    "folke/snacks.nvim",
    opts = {
      scroll = {
        -- Let Neovide handle sub-pixel scrolling natively when running in GUI
        enabled = not vim.g.neovide,
        animate = {
          duration = { step = 10, total = 180 },
          easing = "outCubic",
        },
        animate_repeat = {
          delay = 100,
          duration = { step = 5, total = 50 },
          easing = "outQuad",
        },
      },
    },
  },
}
