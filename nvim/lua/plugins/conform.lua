return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      mode = { "n", "v" },
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      rust = { "rustfmt" },
      c = { "clang-format" },
      cpp = { "clang-format" },
      lua = { "stylua" },
    },
    -- Format on save (set to nil or remove this block to disable)
    format_on_save = {
      timeout_ms = 1000,
      lsp_format = "fallback", -- use the LSP if no formatter is configured
    },
  },
}
