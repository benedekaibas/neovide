-- Telescope fuzzy finder
return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")

    telescope.setup({
      defaults = {
        path_display = { "truncate" },
        -- nvim-treesitter's "main" branch removed the legacy configs/parsers
        -- modules that telescope's preview highlighter depends on; fall back
        -- to regex/:syntax highlighting in the preview pane instead.
        preview = {
          treesitter = false,
        },
        mappings = {
          i = {
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-j>"] = actions.move_selection_next,
            ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
          },
        },
        file_ignore_patterns = {
          "node_modules",
          ".git/",
          "dist/",
          "build/",
          "target/",
          "*.pyc",
          "__pycache__",
        },
      },
      pickers = {
        find_files = {
          hidden = true,
        },
      },
    })

    -- Load extensions
    telescope.load_extension("fzf")
  end,
}
