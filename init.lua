require("core")
require("core.lazy")
require("config.utils").load_mappings "general"
require("config.utils").load_usercommands "general"
require("config.autocmds")
vim.cmd.colorscheme 'fluoromachine'
 -- vim.cmd 'syn match @spell /[^a-zA-Z 0-9]/ contains=@nospell'
 -- vim.cmd 'syn match @spell.markdown /[^a-zA-Z 0-9]/ contains=@nospell'

            --((identifier) @constant (#match? @constant "^[A-Z_]+$"))
