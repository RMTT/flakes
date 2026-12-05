return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons', 'linrongbin16/lsp-progress.nvim', "RMTT/sops.nvim" },
    config = function()
        local opts = {
            icon_enabled = true,
            theme = "catppuccin",
            sections = {
                lualine_c = {
                    "filename",
                    function()
                        return require('sops').status()
                    end,
                },
            },
            tabline = {
                lualine_a = {
                    {
                        "buffers",
                        mode = 2,
                    },
                },
                lualine_z = { "tabs" },
            },
        }
        require('lualine').setup(opts)

        local map_opts = { noremap = true, silent = true }
        vim.keymap.set('n', '<A-p>', '<Cmd>bprevious<CR>', map_opts)
        vim.keymap.set('n', '<A-n>', '<Cmd>bnext<CR>', map_opts)
        for i = 1, 9 do
            vim.keymap.set('n', '<A-' .. i .. '>', '<Cmd>LualineBuffersJump! ' .. i .. '<CR>', map_opts)
        end
        vim.keymap.set('n', '<A-0>', '<Cmd>LualineBuffersJump! $<CR>', map_opts)

        vim.api.nvim_create_augroup("lualine_augroup", { clear = true })
        vim.api.nvim_create_autocmd("User", {
            group = "lualine_augroup",
            pattern = "LspProgressStatusUpdated",
            callback = require("lualine").refresh,
        })
    end
}
