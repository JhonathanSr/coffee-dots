-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.relativenumber = false

-- Neovim ships no filetype for .pyt (ArcGIS Python Toolbox) or .pyw (Windows
-- GUI scripts). Without a filetype they get no LSP, treesitter, formatter or
-- DAP keymaps, so map them to python. Must run before lazy.nvim startup, which
-- is why this lives here and not in config/autocmds.lua (VeryLazy).
vim.filetype.add({
  extension = {
    pyt = "python",
    pyw = "python",
  },
})
