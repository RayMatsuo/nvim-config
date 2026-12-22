return {
    {
        "yanskun/gotests.nvim",
        ft = "go",
        config = function()
            require("gotests").setup()
        end,
        enabled = false
    },
    {
        "nvim-neotest/neotest",
        event = { "BufReadPost", "BufNewFile" },
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "nvim-treesitter/nvim-treesitter",
            'V13Axel/neotest-pest'
        },
        opts = function()
            return require("plugins.configs.neotest")
        end,
        init = function()
            require "config.utils".load_usercommands("neotest")
        end,
        enabled = false
    }
}
