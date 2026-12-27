return {
    "folke/snacks.nvim",
    config = function()
        local snacks = require("snacks")
        local opts = {
            lazygit = {
                win = {
                    border = "rounded",
                },
            },
            terminal = {
                win = {
                    border = "rounded",
                },
            },
        }
        snacks.setup(opts)

        vim.keymap.set({ "n", "t" }, "<A-g>", function()
            snacks.lazygit()
        end, { noremap = true, silent = true, desc = "Toggle lazygit" })
    end,
}
