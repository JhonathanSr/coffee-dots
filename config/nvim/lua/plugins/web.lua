-- Frontend (Angular/HTML) helpers not covered by LazyVim extras.

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Emmet abbreviations in HTML/Angular templates
        emmet_language_server = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "emmet-language-server" } },
  },
}
