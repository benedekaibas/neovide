-- Main Neovim configuration entry point
-- Load core settings
require("options")
require("keymaps")
require("autocmds")

-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load plugins
require("lazy").setup("plugins", {
  change_detection = {
    notify = false,
  },
})

-- Load LSP configuration
require("lsp")

-- Neovide (GUI frontend) specific settings
if vim.g.neovide then
  require("neovide")
end
