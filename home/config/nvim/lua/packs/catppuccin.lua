return {
    "catppuccin/nvim",
    name = 'catppuccin',
    config = function()
        local opts = {
            flavour = "mocha",
            integrations = {
                diffview = true,
            },
        }
        require('catppuccin').setup(opts)

        vim.cmd.colorscheme "catppuccin"
    end
}
