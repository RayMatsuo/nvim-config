local lint = require("lint")

lint.linters_by_ft = {
    php = { 'phpstan' },
    go = { "golangcilint" }
}
lint.linters.phpstan.args = { "analyse", "--no-progress", "--error-format=json", "--memory-limit=2G" }


-- lint.linters.phpstan.cmd="vendor/bin/phpstan"
-- local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

-- vim.diagnostic.config({
--     virtual_text = true,
--      virtual_lines = true
-- })
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
    -- group = lint_augroup,
    callback = function()
        require("lint").try_lint()
    end,
})
