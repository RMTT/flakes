{ pkgs, ... }:
{
  # zsh configuration
  home.packages = with pkgs; [ zsh-patina ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    defaultKeymap = "viins";
    zplug = {
      enable = true;
      plugins = [
        { name = "zsh-users/zsh-autosuggestions"; }
        { name = "zsh-users/zsh-completions"; }
        {
          name = "plugins/extract";
          tags = [ "from:oh-my-zsh" ];
        }
        {
          name = "plugins/git";
          tags = [ "from:oh-my-zsh" ];
        }
        { name = "jeffreytse/zsh-vi-mode"; }
      ];
    };
    initContent = ''
      if [[ "$TERM" == "xterm-kitty" ]] || [[ -n "$KITTY_PID" ]]; then
        alias ssh="kitten ssh"
      fi

      if command -v kubectl &> /dev/null
      then
      	source <(kubectl completion zsh)
      fi

      if command -v zsh-patina &> /dev/null
      then
        eval "$(zsh-patina activate)"
        source <(zsh-patina completion)
      fi

      if [ -e /opt/homebrew ]
      then
        eval "$(/opt/homebrew/bin/brew shellenv)"
      fi
    '';
  };

  # starship configuration
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      character = {
        success_symbol = "[>](bold green)";
        error_symbol = "[>](bold red)";
        vimcmd_symbol = "[<](bold green)";
        vimcmd_replace_one_symbol = "[<](bold purple)";
        vimcmd_replace_symbol = "[<](bold purple)";
        vimcmd_visual_symbol = "[<](bold yellow)";
      };
      package.disabled = true;
      kubernetes.disabled = false;
      shell = {
        disabled = false;
        style = "cyan bold";
      };
    };
  };
}
