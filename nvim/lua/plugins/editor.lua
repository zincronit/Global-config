return {
    -- Oil.nvim: explore directories as if they were files
    {
        "stevearc/oil.nvim",
        opts = {
            view_options = { show_hidden = true },
        },
        keys = {
            { "-", "<cmd>Oil<CR>", desc = "Abrir carpeta padre" },
        },
    },

    -- Telescope: fuzzy finder
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Buscar archivos" },
            { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Buscar texto" },
            { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Buffers abiertos" },
        },
    },

    -- Gitsigns: sutle Git markers in the margin
    {
        "lewis6991/gitsigns.nvim",
        opts = {},
    },
}
