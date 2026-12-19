return {
  "ray-x/lsp_signature.nvim",
  event = "VeryLazy",
  opts = {
    bind = true,
    handler_opts = { border = "rounded" },
    hint_enable = false,      -- no virtual-text hint, only the floating window
    floating_window = true,
    toggle_key = "<C-k>",     -- show/hide the signature in insert mode
  },
  config = function(_, opts)
    require("lsp_signature").setup(opts)
  end,
}
