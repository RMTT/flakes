{
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./homebrew.nix
    ./hammerspoon.nix
    ../ghostty.nix
    ../gpg.nix
  ];

  config = {
    programs.home-manager.enable = true;

    targets.darwin.copyApps.enable = true;
    targets.darwin.linkApps.enable = false;
    home.packages = with pkgs; [
      nh
      ssh-to-age
      gitui
      lazygit
      sshuttle
      lima # for running x86 vms and containers
      htop
      wget
      age
      sops
      fastfetch
      usbutils
      kubectl
      smartmontools
      sequoia-sq

      (pkgs.python3.withPackages (python-pkgs: [ ]))
      uv
      nodejs
      docker
    ];
  };
}
