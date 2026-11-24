return {
    keymap = {
        preset = 'default',
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<Up>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ["<CR>"] = { 'accept', 'snippet_forward', 'fallback' },
        ["<C-c>"] = { 'hide' }
    },

    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 0
        },
        ghost_text = {
            enabled = false
        },
        menu = {
            draw = {
                columns = {
                    { "kind_icon",   "kind",              gap = 1 },
                    { "label",       "label_description", gap = 1 },
                    { "source_name", gap = 1 }
                },
                components = {
                    kind_icon = {
                        text = function(ctx)
                            local icon = ctx.kind_icon
                            if vim.tbl_contains({ "Path" }, ctx.source_name) then
                                local dev_icon, _ = require("nvim-web-devicons").get_icon(ctx.label)
                                if dev_icon then
                                    icon = dev_icon
                                end
                            else
                                icon = require("lspkind").symbol_map[ctx.kind] or ""
                            end

                            return icon .. ctx.icon_gap
                        end,
                        -- Optionally, use the highlight groups from nvim-web-devicons
                        -- You can also add the same function for `kind.highlight` if you want to
                        -- keep the highlight groups in sync with the icons.
                        highlight = function(ctx)
                            local hl = ctx.kind_hl
                            if vim.tbl_contains({ "Path" }, ctx.source_name) then
                                local dev_icon, dev_hl = require("nvim-web-devicons").get_icon(ctx.label)
                                if dev_icon then
                                    hl = dev_hl
                                end
                            end
                            return hl
                        end
                    }
                }
            }
        },
        list = {
            selection = {
                auto_insert = false
            }
        },
        trigger = {
            show_on_keyword = true,
            show_on_insert = true
        }
    },
    sources = {
        default = {
            'lsp',
            'snippets',
            'spell',
            'buffer',
            'path',
            -- "lazydev",
        },
        per_filetype = {
            markdown = {
                "lsp",
                inherit_defaults = true
            }
        },
        providers = {

            -- lazydev = {
            --   name = "LazyDev",
            --   module = "lazydev.integrations.blink",
            --   -- make lazydev completions top priority (see `:h blink.cmp`)
            --   score_offset = 100
            -- },
            snippets = {
                opts = {
                    friendly_snippets = true -- default
                }
            },
            spell = {
                name = 'Spell',
                module = 'blink-cmp-spell',
                opts = {
                    -- EXAMPLE: Only enable source in `@spell` captures, and disable it
                    -- in `@nospell` captures.
                    enable_in_context = function()
                        local curpos = vim.api.nvim_win_get_cursor(0)
                        local captures = vim.treesitter.get_captures_at_pos(
                            0,
                            curpos[1] - 1,
                            curpos[2] - 1
                        )
                        local in_spell_capture = false
                        for _, cap in ipairs(captures) do
                            if cap.capture == 'spell' then
                                in_spell_capture = true
                            elseif cap.capture == 'nospell' then
                                return false
                            end
                        end
                        return in_spell_capture
                    end,
                },
            }
        }
    },
    snippets = { preset = 'luasnip' },
    signature = {
        enabled = true,
        trigger = {
            enabled = true,
            show_on_keyword = true,
            show_on_trigger_character = true,
            show_on_insert = true,
            show_on_insert_on_trigger_character = true
        }
    },
    cmdline = {
        enabled = true,
        keymap = {
            preset = 'inherit',
            ['<Tab>'] = { 'show', 'select_next' },
            ['<S-Tab>'] = { 'select_prev', 'fallback_to_mappings' }
        },
        completion = {
            ghost_text = { enabled = false }
        }
    },
    -- fuzzy = {
    --     sorts = {
    --         function(a, b)
    --             local sort = require('blink.cmp.fuzzy.sort')
    --             if a.source_id == 'spell' and b.source_id == 'spell' then
    --                 return sort.label(a, b)
    --             end
    --         end,
    --         'score',
    --         'exact',
    --         'sort_text',
    --
    --         -- 'label',
    --         -- 'kind',
    --     }
    -- }
}
