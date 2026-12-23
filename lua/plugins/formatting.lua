return {
  -- Formatters run through conform
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        black = { prepend_args = { "--line-length", "120" } },
        ruff_format = { prepend_args = { "--line-length", "120" } },
      },
    },
  },

  -- Ruff language server (used by LazyVim's Python extra)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ruff = {
          init_options = {
            settings = {
              lineLength = 999,
              lint = { ignore = { "E501" } }, -- hides "line too long" warnings
            },
          },
        },
      },
    },
  },
}
