local M = {}
local isdir = require("config.helper").Isdir

local function getPreviewPath()
    local ws = require "workspaces"
    local wsName = ws.name()
    if wsName ~= nil then
        local previewPath = vim.fn.stdpath("data") .. "\\previews\\"
        if not isdir(previewPath) then
            os.execute(string.format('mkdir "%s"', previewPath))
        end

        return previewPath .. wsName .. ".preview"
    else
        vim.notify("Not in workspace!")
        return nil
    end
end
M.general = {
    ["PreviewOpen"] = { function()
        local filepath = getPreviewPath()
        if filepath == nil then
            return
        end
        -- if .preview exists, open browser
        local f = io.open(filepath, "r")

        if f ~= nil then
            local contents = f.read(f, "a")
            io.close(f)
            os.execute(string.format('waterfox.exe -new-tab "%s"', contents))
        else
            -- if not then open .preview file to be edited
            vim.cmd("e " .. filepath)
        end
    end, {} },
    ["Pope"] = {
        function()
            vim.cmd "PreviewOpen"
        end, {}
    },
    ["PreviewEdit"] = {
        function()
            local filepath = getPreviewPath()
            if filepath == nil then
                return
            end
            -- if .preview exists, open browser
            local f = io.open(filepath, "r")

            if f ~= nil then
                -- if not then open .preview file to be edited
                vim.cmd("e " .. filepath)
            end
        end, {}
    },
    ["Pedi"] = {
        function()
            vim.cmd "PreviewEdit"
        end, {}
    },
    ["W"] = {
        function()
            vim.cmd "w"
        end, {}
    },
    ["Q"] = {
        function()
            vim.cmd "q"
        end, {}

    },
    ["MemInspect"] = {
        function()
            local nsn = vim.api.nvim_get_namespaces()

            local counts = {}

            for name, ns in pairs(nsn) do
                for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                    local count = #vim.api.nvim_buf_get_extmarks(buf, ns, 0, -1, {})
                    if count > 0 then
                        counts[#counts + 1] = { name = name, buf = buf, count = count, ft = vim.bo[buf].ft }
                    end
                end
            end
            table.sort(counts, function(a, b)
                return a.count > b.count
            end)
            vim.print(counts)
        end, {}
    }
}

M.easypick = {
    ["EP"] = {
        function()
            vim.cmd "Easypick"
        end, {}
    }
}
M.neotest = {
    ["NTR"] = {
        function(opts)
            if opts.bang then
                vim.cmd "Neotest run file"
            else
                vim.cmd "Neotest run"
            end
        end, { bang = true }
    }
}
M.alpha = {
    ["Pet"] = {
        function()
            local petMessages = { "meoooow mew mew", "nya? mrrrrpppth", "nyaaaaa *nuzzles against your fingers" }
            vim.notify(petMessages[math.random(1, #petMessages)], nil, { render = "compact" })
        end, {}
    },
    ["Scritchies"] = {
        function()
            local scritchMessages = { "mrrp... arp.. mppp...", "mrrrrrp", "purrrrrrr....." }
            vim.notify(scritchMessages[math.random(1, #scritchMessages)], nil, { render = "compact" })
        end, {}
    },
    ["Cuddle"] = {
        function()
            local cuddleMessages = {
                "you feel your worries melt away",
                "the warmth of the cat embraces you back,keeping you safe from the cold",
                "the cat nuzzles its face against yours.", "the cat purrs against your chest",
                "you sink your fingers into the warm fluff", "you think you are going to have a peaceful rest tonight"
            }
            vim.notify(cuddleMessages[math.random(1, #cuddleMessages)], nil, { render = "compact" })
        end, {}

    },
    ["Observe"] = {
        function()
            local observeMessaegs = { "🐈 <- THE CAT OBSERVED", "🐈 <- IT STANDIN", " <- WHERE DID IT GO?" }
            vim.notify(observeMessaegs[math.random(1, #observeMessaegs)], nil, { render = "compact" })
        end, {}
    },

}
M.ccc = {

    ['ColorPicker'] = {
        function()
            vim.notify("Correct command is CccPick!")
            vim.cmd("CccPick")
        end, {}
    }
}


return M
