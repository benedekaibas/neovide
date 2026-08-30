-- Key mappings
local keymap = vim.keymap

-- Set leader key to space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- General keymaps
keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })
keymap.set("n", "<leader>x", ":x<CR>", { desc = "Save and quit" })

-- Smart quit: if this is the last window showing the last real buffer,
-- return to the alpha dashboard instead of closing Neovide/Neovim entirely.
local function smart_quit()
  local only_window = #vim.api.nvim_list_tabpages() == 1 and #vim.api.nvim_tabpage_list_wins(0) == 1
  local listed = vim.tbl_filter(function(b)
    return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted
  end, vim.api.nvim_list_bufs())

  if only_window and #listed <= 1 then
    local buf = vim.api.nvim_get_current_buf()
    require("alpha").start(false)
    if vim.api.nvim_buf_is_valid(buf) then
      pcall(vim.api.nvim_buf_delete, buf, { force = true })
    end
  else
    vim.cmd("q")
  end
end

vim.api.nvim_create_user_command("SmartQuit", smart_quit, {})
-- Redirect a bare typed ":q" to SmartQuit; ":q!", ":qa", etc. are untouched.
vim.cmd([[cnoreabbrev <expr> q (getcmdtype() == ':' && getcmdline() == 'q') ? 'SmartQuit' : 'q']])

keymap.set("n", "<leader>q", smart_quit, { desc = "Quit" })

-- Clear search highlights
keymap.set("n", "<Esc>", ":noh<CR>", { desc = "Clear search highlights" })

-- Better window navigation
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Buffer navigation (fast switching)
keymap.set("n", "<Tab>", ":bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<S-Tab>", ":bprevious<CR>", { desc = "Previous buffer" })
keymap.set("n", "[b", ":bprevious<CR>", { desc = "Previous buffer" })
keymap.set("n", "]b", ":bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

-- Better indenting
keymap.set("v", "<", "<gv", { desc = "Indent left" })
keymap.set("v", ">", ">gv", { desc = "Indent right" })

-- Move text up and down
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move text down" })
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move text up" })

-- Keep cursor centered when scrolling
keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down" })
keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up" })
keymap.set("n", "n", "nzzzv", { desc = "Next search result" })
keymap.set("n", "N", "Nzzzv", { desc = "Previous search result" })

keymap.set("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Toggle breakpoint" })
keymap.set("n", "<leader>dc", function() require("dap").continue() end, { desc = "Debug continue" })
keymap.set("n", "<leader>di", function() require("dap").step_into() end, { desc = "Debug step into" })
keymap.set("n", "<leader>do", function() require("dap").step_over() end, { desc = "Debug step over" })
keymap.set("n", "<leader>dO", function() require("dap").step_out() end, { desc = "Debug step out" })
keymap.set("n", "<leader>dr", function() require("dap").repl.toggle() end, { desc = "Debug REPL" })
keymap.set("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Toggle debug UI" })
keymap.set("n", "<leader>dt", function() require("dap").terminate() end, { desc = "Debug terminate" })

-- Telescope keymaps (will be available after plugins load)
keymap.set("n", "<leader>ff", ":Telescope find_files<CR>", { desc = "Find files" })
keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", { desc = "Live grep" })
keymap.set("n", "<leader>fb", ":Telescope buffers<CR>", { desc = "Find buffers" })
keymap.set("n", "<leader>fr", ":Telescope oldfiles<CR>", { desc = "Recent files" })
keymap.set("n", "<leader>fc", ":Telescope colorscheme<CR>", { desc = "Change colorscheme" })
keymap.set("n", "<leader>fh", ":Telescope help_tags<CR>", { desc = "Help tags" })
keymap.set("n", "<leader>fw", ":Telescope grep_string<CR>", { desc = "Find word under cursor" })
keymap.set("v", "<leader>fw", ":Telescope grep_string<CR>", { desc = "Find selected text" })

-- LSP keymaps (set when LSP attaches)
keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Show references" })
keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code actions" })
keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })
keymap.set("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Show diagnostics" })
keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
