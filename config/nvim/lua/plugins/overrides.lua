-- Plugin overrides that are not covered by LazyVim extras.

return {
  -- Diagnostics / references list
  {
    "folke/trouble.nvim",
    opts = { use_diagnostic_signs = true },
  },

  -- Symbol outline (archived upstream, kept as-is)
  {
    "simrat39/symbols-outline.nvim",
    cmd = "SymbolsOutline",
    keys = { { "<leader>cs", "<cmd>SymbolsOutline<cr>", desc = "Symbols Outline" } },
    config = true,
  },
}
