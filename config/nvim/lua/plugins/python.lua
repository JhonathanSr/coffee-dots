-- Python: Pyright (types) + Ruff (lint/format) + debugpy (DAP).

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Static type checking / completions.
        pyright = {},
        -- Fast lint + import sorting, both as LSP and via conform.
        ruff = {
          init_options = { settings = { logLevel = "error" } },
        },
      },
      setup = {
        ruff = function()
          Snacks.util.lsp.on({ name = "ruff" }, function(_, client)
            -- Hover stays with Pyright so both LSPs don't pop it twice.
            client.server_capabilities.hoverProvider = false
          end)
        end,
      },
    },
  },
  {
    "mason-org/mason.nvim",
    -- Pyright and Ruff are installed by mason-lspconfig; debugpy provides the
    -- "debugpy-adapter" shim used by nvim-dap-python below.
    opts = { ensure_installed = { "debugpy" } },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_organize_imports", "ruff_format" },
      },
    },
  },
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = { "mfussenegger/nvim-dap" },
    -- stylua: ignore
    keys = {
      { "<leader>dPt", function() require("dap-python").test_method() end, desc = "Debug Method", ft = "python" },
      { "<leader>dPc", function() require("dap-python").test_class() end, desc = "Debug Class", ft = "python" },
    },
    config = function()
      require("dap-python").setup("debugpy-adapter")
    end,
  },
}
