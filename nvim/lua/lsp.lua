-- LSP server configurations
local cmp_nvim_lsp = require("cmp_nvim_lsp")

-- Add additional capabilities for autocompletion
local capabilities = cmp_nvim_lsp.default_capabilities()

-- Diagnostic configuration
-- virtual_text is disabled in favor of an auto-popup float below: virtual
-- text isn't real buffer content (can't be yanked/copied) and it stretches
-- the line it's attached to instead of showing separately.
vim.diagnostic.config({
    virtual_text = false,
    signs = true,
    update_in_insert = false,
    underline = true,
    severity_sort = true,
    float = {
        border = "rounded",
        source = "always",
        focusable = true,
    },
})

-- Diagnostic signs
local signs = { Error = "✘", Warn = "▲", Hint = "⚑", Info = "»" }
for type, icon in pairs(signs) do
    local hl = "DiagnosticSign" .. type
    vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end

-- Automatically show the diagnostic float when the cursor rests on a line
-- that has one. The window is focusable, so pressing <C-w>w (or clicking
-- into it in Neovide) lets you select and copy its text like any buffer.
vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
        vim.diagnostic.open_float(nil, { scope = "cursor" })
    end,
})

-- Format on save for servers that support it
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client:supports_method("textDocument/formatting") then
            vim.api.nvim_create_autocmd("BufWritePre", {
                buffer = args.buf,
                callback = function()
                    local ok, gitsigns = pcall(require, "gitsigns")
                    if not ok then
                        vim.lsp.buf.format({ bufnr = args.buf })
                        return
                    end

                    local hunks = gitsigns.get_hunks(args.buf)
                    if not hunks or #hunks == 0 then
                        return
                    end

                    local line_count = vim.api.nvim_buf_line_count(args.buf)

                    if line_count == 0 then
                        return
                    end

                    for _, hunk in ipairs(hunks) do
                        if hunk.type ~= "delete" and hunk.added.count > 0 then
                            local start_line = math.min(math.max(hunk.added.start, 1), line_count)
                            local end_line = math.min(start_line + hunk.added.count - 1, line_count)
                            if start_line <= end_line then
                                vim.lsp.buf.format({
                                    bufnr = args.buf,
                                    range = {
                                        ["start"] = { start_line - 1, 0 },
                                        ["end"] = { end_line - 1, vim.fn.col({ end_line, "$" }) - 1 },
                                    },
                                })
                            end
                        end
                    end
                end,
            })
        end

        -- Highlight other usages of the symbol under the cursor
        if client and client:supports_method("textDocument/documentHighlight") then
            local group = vim.api.nvim_create_augroup("lsp_document_highlight", { clear = false })
            vim.api.nvim_clear_autocmds({ buffer = args.buf, group = group })
            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                group = group,
                buffer = args.buf,
                callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd("CursorMoved", {
                group = group,
                buffer = args.buf,
                callback = vim.lsp.buf.clear_references,
            })
        end
    end,
})

-- Python: pyright
vim.lsp.config("pyright", {
    capabilities = capabilities,
    settings = {
        python = {
            analysis = {
                typeCheckingMode = "basic",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
            },
        },
    },
})

-- C++: clangd
vim.lsp.config("clangd", {
    capabilities = capabilities,
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders=1",
    },
})

-- Rust: rust-analyzer
vim.lsp.config("rust_analyzer", {
    capabilities = capabilities,
    settings = {
        ["rust-analyzer"] = {
            cargo = {
                allFeatures = true,
            },
            checkOnSave = {
                command = "clippy",
            },
        },
    },
})

-- Lua: lua_ls (for Neovim config editing)
vim.lsp.config("lua_ls", {
    capabilities = capabilities,
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
            },
            telemetry = {
                enable = false,
            },
        },
    },
})

vim.lsp.enable({ "pyright", "clangd", "rust_analyzer", "lua_ls" })
