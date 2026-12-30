return {
    {
        "nvim-lua/plenary.nvim",
    },

    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        cmd = "Telescope",
        opts = {
            defaults = {
                file_ignore_patterns = {
                    "%.git/",
                    "node_modules/",
                    "target/",
                },
            },
        },
    },
}
