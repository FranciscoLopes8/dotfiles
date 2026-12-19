local bg, fg = "#282C34", "#ABB2BF"

local function mode(color)
  return {
    a = { fg = bg, bg = color, gui = "bold" },
    b = { fg = "#50FA7B", bg = "#4B5263", gui = "bold" },
    c = { fg = fg, bg = "#3E4452" },
  }
end

local vimtheme = {
  normal   = mode("#C678DD"),
  insert   = mode("#61AFEF"),
  visual   = mode("#E5C07B"),
  replace  = mode("#E06C75"),
  command  = mode("#C678DD"),
  terminal = mode("#61AFEF"),
  inactive = {
    a = { fg = "#5C6370", bg = "#2C313A" },
    b = { fg = "#5C6370", bg = "#2C313A" },
    c = { fg = "#5C6370", bg = "#2C313A" },
  },
}

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = vimtheme,
      globalstatus = true, -- one statusline for all splits
      section_separators = { left = "", right = "" },
      component_separators = { left = "", right = "" },
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch", "diff", "diagnostics" },
      lualine_c = { { "filename", path = 1 } }, -- path = 1 shows the relative path
      lualine_x = {
        {
          -- show which LSP servers are attached
          function()
            local clients = vim.lsp.get_clients({ bufnr = 0 })
            if #clients == 0 then
              return ""
            end
            local names = {}
            for _, c in ipairs(clients) do
              table.insert(names, c.name)
            end
            return " " .. table.concat(names, ",")
          end,
        },
        "filetype",
      },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
  },
}
