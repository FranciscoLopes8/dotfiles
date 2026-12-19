return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false, -- this plugin does not support lazy-loading
    build = ":TSUpdate",
    config = function()
      -- Parsers to install (no-op if already installed, runs asynchronously)
      require("nvim-treesitter").install({
        "rust", "c", "cpp", "lua", "vim", "vimdoc", "bash", "markdown", "markdown_inline",
      })

      -- Highlighting and folding are not automatic: enable them per filetype
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "rust", "c", "cpp", "lua", "vim", "help", "sh", "bash", "markdown" },
        callback = function()
          -- Skip silently if the parser isn't installed yet
          if not pcall(vim.treesitter.start) then
            return
          end

          -- Treesitter folding (everything starts unfolded)
          vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo[0][0].foldmethod = "expr"
          vim.wo[0][0].foldlevel = 99

          -- Experimental treesitter indentation (uncomment to try)
          -- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
