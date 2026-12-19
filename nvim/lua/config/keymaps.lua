-- bottom terminal 
vim.keymap.set("n", "<leader>t", "<cmd>botright 15split | term<cr>", { desc = "Terminal (bottom)" })

-- start terminal in insert mode
vim.api.nvim_create_autocmd("TermOpen", {
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.cmd("startinsert")
  end,
})
