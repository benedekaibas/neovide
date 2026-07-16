-- Treesitter for better syntax highlighting
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local ensure_installed = {
      "python",
      "cpp",
      "c",
      "lua",
      "vim",
      "vimdoc",
      "bash",
      "json",
      "yaml",
      "markdown",
      "markdown_inline",
      "regex",
    }

    require("nvim-treesitter").install(ensure_installed)

    -- Filetypes to enable highlighting/indent for (parser names don't always
    -- match filetypes, e.g. the "vimdoc" parser applies to "help" files).
    local filetypes = {
      "python",
      "cpp",
      "c",
      "lua",
      "vim",
      "help",
      "bash",
      "json",
      "yaml",
      "markdown",
    }

    vim.api.nvim_create_autocmd("FileType", {
      pattern = filetypes,
      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
