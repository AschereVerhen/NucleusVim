-- /home/aschere/.config/nvim/init.lua

-- 1. Custom colors (before any other setup)
require("my_colors").apply_wal_colors()

-- 2. Essential Neovim option
vim.o.termguicolors = true

-- 3. LAZY.NVIM BOOTSTRAP (KEEP THIS ENTIRE BLOCK HERE)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)
-- END BOOTSTRAP

-- 4. Load the plugin list and configuration from the module
require("config.lazy")
