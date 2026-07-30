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
