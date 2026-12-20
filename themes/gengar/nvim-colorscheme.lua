return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        opts = {
            flavour = "mocha",
            transparent_background = true,
            color_overrides = {
                mocha = {
                    base = "#120c18",
                    mantle = "#0d0812",
                    crust = "#08050c",
                    mauve = "#b48ead",
                    lavender = "#c6a0f6",
                },
            },
        },
        config = function(_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme("catppuccin")
        end,
    },
}
