{ lib, ... }:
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

  home.file.".Brewfile".text = lib.concatLines (
    map (x: ''tap "${x}"'') taps
    ++ map (x: ''brew "${x}"'') brews
    ++ map (x: ''cask "${x}"'') casks
  );
}
