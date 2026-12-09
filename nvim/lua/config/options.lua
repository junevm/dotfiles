-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Step 1 line per mouse/trackpad scroll event instead of jumping 3 lines
vim.opt.mousescroll = "ver:1,hor:6"

-- If launched via Neovide GUI, keep scroll animation snappy (VS Code feel)
if vim.g.neovide then
  vim.g.neovide_scroll_animation_length = 0.15
  vim.g.neovide_scroll_animation_far_lines = 1
end
