return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<leader>cc", "<cmd>ToggleTerm<cr>", desc = "Terminal (float)" },
  },
  opts = {
    direction = "float",
    shell = vim.o.shell,
    float_opts = {
      border = "rounded",
      width = function() return math.floor(vim.o.columns * 0.85) end,
      height = function() return math.floor(vim.o.lines * 0.85) end,
    },
    on_open = function(term)
      vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], { buffer = term.bufnr })
    end,
  },
}
