return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "saghen/blink.cmp",
        },
        config = function()
            require("mason").setup()

            local mason_servers = {
                "clangd",        -- C / C++
                "pyright",       -- Python
                "lua_ls",        -- Lua
                "bashls",        -- Bash
            }

            local system_servers = {
                "jdtls",        
                -- "asm_lsp",    
            }

            require("mason-lspconfig").setup({
                ensure_installed = mason_servers,
            })

            local capabilities = require("blink.cmp").get_lsp_capabilities()

            for _, server in ipairs(vim.list_extend(vim.deepcopy(mason_servers), system_servers)) do
                vim.lsp.config(server, { capabilities = capabilities })
                vim.lsp.enable(server)
            end

            vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Ir a definición" })
            vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Ver documentación" })
            vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Renombrar" })
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Acción de código" })
        end,
    },
    {
        "saghen/blink.cmp",
        version = "*",
        opts = {
            keymap = { preset = "default" },
            appearance = { nerd_font_variant = "mono" },
            sources = { default = { "lsp", "path", "snippets", "buffer" } },
        },
    },
}
