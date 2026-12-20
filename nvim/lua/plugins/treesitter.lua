return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        build  = ":TSUpdate",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = { "c", "cpp", "python", "java", "lua", "bash", "sql", "nasm" },
                auto_install = true,
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },
}
