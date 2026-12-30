return {
    {
        "williamboman/mason.nvim",
        lazy = false,
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        lazy = false,
        dependencies = { "williamboman/mason.nvim" },
        opts = {
            -- installed on first start of a new machine. rust-analyzer is
            -- not here: it comes from pacman (rust_analyzer below)
            ensure_installed = { "basedpyright", "ruff", "gopls", "dockerls" },
        },
    },
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()

            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
                underline = true,
                severity_sort = true,
                update_in_insert = false,
            })

            vim.keymap.set("n", "K", function()
                vim.diagnostic.open_float(nil, { focusable = false })
            end)

            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            -- ask servers to send labelDetails (source crate/module) with items
            capabilities.textDocument.completion.completionItem.labelDetailsSupport = true

            vim.lsp.config("*", {
                capabilities = capabilities,
            })


            vim.lsp.config("ts_ls", {
                flags = {
                    debounce_text_changes = 500,
                },
            })
            vim.lsp.config("solargraph", {})
            vim.lsp.config("html", {})
            vim.lsp.config("lua_ls", {})
            vim.lsp.config("clangd", {
                cmd = { "clangd", "--completion-style=detailed" },
            })

            local julia = vim.fn.expand("~/.julia/environments/nvim-lspconfig/bin/julia")
            if vim.fn.filereadable(julia) == 1 then
                local julials_cmd = vim.lsp.config.julials and vim.lsp.config.julials.cmd
                if type(julials_cmd) == "table" then
                    julials_cmd = vim.deepcopy(julials_cmd)
                    julials_cmd[1] = julia
                    vim.lsp.config("julials", { cmd = julials_cmd })
                end
            end

            vim.lsp.config("rust_analyzer", {
                cmd = { "rust-analyzer" },
                settings = {
                    ["rust-analyzer"] = {
                        cargo = { targetDir = true },
                    },
                },
            })

            vim.lsp.config("basedpyright", {
                settings = {
                    basedpyright = {
                        analysis = {
                            typeCheckingMode = "standard",
                        },
                    },
                },
            })

            vim.lsp.enable({
                "ts_ls",
                "solargraph",
                "html",
                "lua_ls",
                "clangd",
                "julials",
                "rust_analyzer",
                "basedpyright",
                "ruff",      -- python formatting + lint (<leader>gf)
                "gopls",
                "dockerls",
                "marksman",  -- markdown: links, headings, references
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local client = vim.lsp.get_client_by_id(args.data.client_id)
                    if not client or not client:supports_method("textDocument/formatting") then
                        return
                    end
                    vim.api.nvim_create_autocmd("BufWritePre", {
                        group = vim.api.nvim_create_augroup("LspFormat" .. args.buf, { clear = true }),
                        buffer = args.buf,
                        callback = function()
                            vim.lsp.buf.format({ bufnr = args.buf, async = false })
                        end,
                    })
                end,
            })

            vim.keymap.set("n", "m", function()
              vim.lsp.buf.hover({border="rounded"})
            end, {})
            vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
            vim.keymap.set("n", "<leader>gD", vim.lsp.buf.declaration, {})
            vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
        end,
    },
}
