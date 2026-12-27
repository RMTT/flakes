{ config, lib, ... }:
lib.mkIf (config.nixpkgs.system == "aarch64-darwin") (
  let
    taps = [
      "Sanyam-G/switch"
      "dart-lang/dart"
      "hammerspoon/tap"
    ];

    brews = [
      "ykman"
      "container"
      "fluxcd"
      "openspec"
      "dart"
    ];

    casks = [
      "hammerspoon/tap/hammerspoon2"
      "the-unarchiver"
      "cloudmounter"
      "google-chrome"
      "bitwarden"
      "font-fira-code-nerd-font"
      "tailscale-app"
      "notion"
      "zotero"
      "opencode-desktop"
      "antigravity-cli"
      "antigravity"
      "Sanyam-G/switch/switch" # for switch windows in current Space
      "appcleaner"
      "omniwm"
      "readdle-spark"
      "betterdisplay"
    ];

  in
  {
    home.sessionPath = [ "/opt/homebrew/bin" ];

    home.sessionVariables = {
      HOMEBREW_BUNDLE_FILE = "~/.Brewfile";
    };
    home.file.".Brewfile" = {
      text =
        (lib.concatMapStrings (
          tap:
          ''tap "''
          + tap
          + ''
            "
          ''

        ) taps)
        + (lib.concatMapStrings (
          brew:
          ''brew "''
          + brew
          + ''
            "
          ''

        ) brews)
        + (lib.concatMapStrings (
          cask:
          ''cask "''
          + cask
          + ''
            "
          ''

        ) casks);
    };
  }
)
