vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.laststatus = 3      -- one global statusline (lualine)
vim.opt.showmode = false

vim.keymap.set("n", "<leader>cc", ":set colorcolumn=80<cr>", { desc = "Colorcolumn 80" })

-- Colors carried over from MyColors()
local function my_colors()
  local hl = function(name, opts) vim.api.nvim_set_hl(0, name, opts) end

  hl("Normal",       { fg = "#ABB2BF", bg = "NONE" })
  hl("CursorLine",   { bg = "#2C313A" })
  hl("LineNr",       { fg = "#5C6370" })
  hl("CursorLineNr", { fg = "#E5C07B", bold = true })
  hl("EndOfBuffer",  { fg = "#5C6370" })
  hl("Statement",    { fg = "#C678DD" })
  hl("Type",         { fg = "#50FA7B" })
  hl("PreProc",      { fg = "#E06C75" })
  hl("Comment",      { fg = "#5C6370", italic = true })
  hl("String",       { fg = "#50FA7B" })
  hl("Constant",     { fg = "#D19A66" })
  hl("Function",     { fg = "#61AFEF" })
  hl("StatusLine",   { fg = "#ABB2BF", bg = "#3E4452" })
  hl("StatusLineNC", { fg = "#5C6370", bg = "#2C313A" })

  -- Treesitter captures that don't fall back to the groups above
  hl("@keyword",          { link = "Statement" })
  hl("@keyword.function", { link = "Statement" })
  hl("@keyword.return",   { link = "Statement" })
  hl("@function.call",    { link = "Function" })
  hl("@function.method",  { link = "Function" })
  hl("@function.macro",   { link = "PreProc" })
  hl("@type.builtin",     { link = "Type" })
  hl("@number",           { link = "Constant" })
  hl("@boolean",          { link = "Constant" })

  -- gitsigns: same green / blue / red / yellow as the theme
  hl("GitSignsAdd",          { fg = "#50FA7B", bold = true })
  hl("GitSignsChange",       { fg = "#61AFEF", bold = true })
  hl("GitSignsDelete",       { fg = "#E06C75", bold = true })
  hl("GitSignsTopdelete",    { fg = "#E06C75", bold = true })
  hl("GitSignsChangedelete", { fg = "#E5C07B", bold = true })
  hl("GitSignsUntracked",    { fg = "#50FA7B" })

  -- staged changes: a dimmer version of the same colors
  hl("GitSignsStagedAdd",          { fg = "#2E9E4F" })
  hl("GitSignsStagedChange",       { fg = "#3A7CB5" })
  hl("GitSignsStagedDelete",       { fg = "#A8505A" })
  hl("GitSignsStagedTopdelete",    { fg = "#A8505A" })
  hl("GitSignsStagedChangedelete", { fg = "#B08F5A" })
  hl("GitSignsStagedUntracked",    { fg = "#2E9E4F" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("mycolors", { clear = true }),
  callback = my_colors,
})

my_colors()
