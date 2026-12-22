return {
    {
        'saghen/blink.cmp',
        event = "User FilePost",
        dependencies = {
            'saghen/blink.lib',
            'rafamadriz/friendly-snippets',
            "onsails/lspkind.nvim",
            "L3MON4D3/LuaSnip",
            'ribru17/blink-cmp-spell',
            -- 'saghen/blink.compat'
            -- "folke/lazydev.nvim"
        },
        build = function()
            require('blink.cmp').build():pwait()
        end,

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = function()
            return require "plugins.configs.blink"
        end
    },
    {
        "neovim/nvim-lspconfig",
        event = "User FilePost",
        init = function()
            require("plugins.configs.lspconfig").defaults()
            require("config.utils").load_mappings "lspconfig"
            require "config.lsp"
        end
    },
    {
        "jwalton512/vim-blade",
        ft = { "blade", "php" }
    },
    {
        'stevearc/conform.nvim',
        config = function()
            require "plugins.configs.conform"
        end
    },
    {
        "nvim-treesitter/nvim-treesitter-context",
        event = "User FilePost"
    },

    {
        "L3MON4D3/LuaSnip",
        dependencies = {
            'rafamadriz/friendly-snippets'
        },
        config = function()
            require "plugins.configs.luasnip"
        end,

        event = "User FilePost",
    },
    {
        'saghen/blink.compat',
        -- use v2.* for blink.cmp v1.*
        version = '2.*',
        -- make sure to set opts so that lazy.nvim calls blink.compat's setup
        opts = {},
        enabled = false
    },
    {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = function()
            return require "plugins.configs.lazydev"
        end,
        enabled = true
    },

    {
        "dense-analysis/ale",
        init = function()
            require "plugins.configs.ale"
        end,
        event = { "BufReadPre", "BufNewFile" },
        enabled = true
    },
    {
        "hrsh7th/nvim-cmp",
        event = "User FilePost",
        -- lazy = false,
        dependencies = {
            {
                -- snippet plugin
                "L3MON4D3/LuaSnip",
                dependencies = "rafamadriz/friendly-snippets",
                opts = { history = true, updateevents = "TextChanged,TextChangedI" },
                config = function(_, opts)
                    require("plugins.configs.luasnip").luasnip(opts)
                end
            },
            -- autopairing of (){}[] etc
            {
                "windwp/nvim-autopairs",
                opts = {
                    fast_wrap = {},
                    disable_filetype = { "TelescopePrompt", "vim" }
                },
                config = function(_, opts)
                    require("nvim-autopairs").setup(opts)

                    -- setup cmp for autopairs
                    local cmp_autopairs = require "nvim-autopairs.completion.cmp"
                    require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
                end
            },
            -- cmp sources plugins
            {
                "saadparwaiz1/cmp_luasnip",
                "hrsh7th/cmp-nvim-lua",
                "hrsh7th/cmp-nvim-lsp",
                "hrsh7th/cmp-buffer",
                "hrsh7th/cmp-path",
                "onsails/lspkind.nvim",
                "hrsh7th/cmp-nvim-lsp-signature-help"
            }
        },
        opts = function()
            return require "plugins.configs.cmp"
        end,
        config = function(_, opts)
            require("cmp").setup(opts)
        end,
        init = function()
        end,
        enabled = false
    }
}
