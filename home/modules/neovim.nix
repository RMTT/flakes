{ pkgs, ... }:
{
  xdg.configFile."nvim/lua".source = ../config/nvim/lua;
  xdg.configFile."nvim/lsp".source = ../config/nvim/lsp;
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;
    withPython3 = true;
    withNodeJs = true;
    withRuby = true;
    initLua = builtins.readFile ../config/nvim/init.lua;
    # language servers and formatters
    extraPackages = with pkgs; [
      ripgrep
      lua-language-server
      ruff
      ty
      cmake-language-server
      tree-sitter
      clang-tools
      efm-langserver
      vtsls
      vscode-langservers-extracted
      gopls
      black
      shellcheck
      bash-language-server
      shfmt
      nixd
      nixfmt
      jq
      terraform-ls
      terraform
      # for markdown render
      (python3.withPackages (ps: with ps; [ pylatexenc ]))
      eslint
      prettier
      typespec
    ];
  };
}
