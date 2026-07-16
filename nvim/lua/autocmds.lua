-- Automatically change Neovim's cwd to the project root (nearest .git)
-- whenever you open a file, so pickers like Telescope's find_files are
-- always scoped to the project instead of wherever Neovide/Neovim started.
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function(args)
    local bufname = vim.api.nvim_buf_get_name(args.buf)
    if bufname == "" or vim.bo[args.buf].buftype ~= "" then
      return
    end

    local root = vim.fs.root(bufname, { ".git" })
    if root and root ~= vim.uv.cwd() then
      vim.fn.chdir(root)
    end
  end,
})
