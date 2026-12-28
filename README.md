# Description

Home Manager and macOS configuration repository. NixOS configurations for `oracle` and `kube-runner` have moved to the `services` repository.

## macOS

Required apps:
+ `nix`
+ `homebrew`
+ `home-manager`

Configurations steps:
+ `home-manager` switch --flake .#darwin
+ `brew` bundle --global
+ configure rectangle app
+ configure skhd app
