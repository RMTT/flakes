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
  ];

  config = {
    programs.home-manager.enable = true;

    targets.darwin.copyApps.enable = true;
    targets.darwin.linkApps.enable = false;
    home.packages = with pkgs; [
      nh
      ssh-to-age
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
      age-plugin-yubikey

      (pkgs.python3.withPackages (python-pkgs: [ ]))
      uv
      nodejs
      docker
    ];
  };
}
