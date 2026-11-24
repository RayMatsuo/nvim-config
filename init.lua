require("core")
require("core.lazy")
require("config.utils").load_mappings "general"
require("config.utils").load_usercommands "general"
require("config.autocmds")
require("config.helper").LoadHL()
vim.cmd.colorscheme 'fluoromachine'
