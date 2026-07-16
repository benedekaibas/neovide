-- Start screen / dashboard shown on launch and when the last file is closed
return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    dashboard.section.header.val = {
      "                                                     ",
      "  _   _                 _                            ",
      " | \\ | | ___  _____   _(_)_ __ ___                    ",
      " |  \\| |/ _ \\/ _ \\ \\ / / | '_ ` _ \\                   ",
      " | |\\  |  __/ (_) \\ V /| | | | | | |                  ",
      " |_| \\_|\\___|\\___/ \\_/ |_|_| |_| |_|                  ",
      "                                                     ",
    }

    dashboard.section.buttons.val = {
      dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
      dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
      dashboard.button("g", "  Live grep", ":Telescope live_grep<CR>"),
      dashboard.button("n", "  New file", ":enew<CR>"),
      dashboard.button("q", "  Quit", ":qa<CR>"),
    }

    dashboard.section.footer.val = ""

    dashboard.section.header.opts.hl = "AlphaHeader"
    dashboard.section.buttons.opts.hl = "AlphaButtons"
    dashboard.section.footer.opts.hl = "AlphaFooter"

    alpha.setup(dashboard.opts)

    -- Show the dashboard when Neovim starts with no file argument
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        if vim.fn.argc() == 0 and vim.bo.filetype == "" and vim.fn.line2byte("$") == -1 then
          alpha.start(false)
        end
      end,
    })
  end,
}
