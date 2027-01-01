{
  pkgs,
  ...
}:
{
  imports = [
    ./homebrew.nix
    ./hammerspoon.nix
    ../ghostty.nix
  ];

  targets.darwin = {
    copyApps.enable = true;
    linkApps.enable = false;
  };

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
    openssh

    python3
    uv
    nodejs
    docker
  ];
}
