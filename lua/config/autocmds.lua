-- local M = {}
local helper = require("config.helper")

-- Start correct treesitter parser on filetype
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        pcall(vim.treesitter.start)
    end
})
vim.api.nvim_create_autocmd('ColorScheme', {
    group = vim.api.nvim_create_augroup('LeapBackdrop', {}),
    callback = function()
        require('leap.user').set_backdrop_highlight('Comment')
    end
})

vim.api.nvim_create_autocmd('RecordingEnter', {
    callback = function()
        helper.SetCursorBG(require("config.config").ui.cursor.cursor_recording_bg)
    end
})

vim.api.nvim_create_autocmd('RecordingLeave', {
    callback = function()
        helper.ResetCursorBG()
    end
})
