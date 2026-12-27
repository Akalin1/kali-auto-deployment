-- Set 24-bit colour
vim.opt.termguicolors = true
vim.opt.encoding = "utf-8"

-- Clipboard
-- Inside tmux, yank via tmux load-buffer -w: sets the tmux buffer and
-- forwards OSC 52 to the attached terminal (Alacritty / electerm).
-- A dict provider avoids depending on the "osc52" name (Neovim >= 0.10).
if vim.env.TMUX then
  vim.g.clipboard = {
    name = "tmux-osc52",
    copy = {
      -- tee to xsel too: VMware syncs xsel-written clipboard to Windows,
      -- while load-buffer -w sends OSC 52 to electerm/Alacritty.
      ["+"] = { "bash", "-c", [[d=$(cat; printf x); d=${d%x}; printf %s "$d" | tmux load-buffer -w -; printf %s "$d" | xsel --clipboard --input 2>/dev/null]] },
      ["*"] = { "bash", "-c", [[d=$(cat; printf x); d=${d%x}; printf %s "$d" | tmux load-buffer -w -; printf %s "$d" | xsel --clipboard --input 2>/dev/null]] },
    },
    paste = {
      ["+"] = { "tmux", "save-buffer", "-" },
      ["*"] = { "tmux", "save-buffer", "-" },
    },
    cache_enabled = 1,
  }
elseif vim.env.SSH_TTY and vim.ui.clipboard and vim.ui.clipboard.osc52 then
  local osc52 = vim.ui.clipboard.osc52
  vim.g.clipboard = {
    name = "osc52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = osc52.paste("+"), ["*"] = osc52.paste("*") },
  }
end
vim.api.nvim_set_option("clipboard", "unnamedplus")

-- Sidebar
vim.opt.number = true    -- set nu
vim.opt.numberwidth = 3

-- Setting indents and tab
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
-- LeaderKey 'space'
vim.g.mapleader = " "

-- store Lazy plugins path
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
-- If Lazy Not exists,Download it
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
-- Add the LazyPlugin path to runtimepath
vim.opt.rtp:prepend(lazypath)

-- Load lazy
require("lazy").setup({
-- Import lua/Plugins *.lua
  spec = {
    { import = "plugins" },
  },
  -- Colorscheme that will be used when installing plugins
  install = { colorscheme = { "habamax" } },
  -- Automatically check plugin updates
  checker = { enabled = true },
})



