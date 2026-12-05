# Description

My infrastructure configuration via NixOS and kubernetes for my homelab

## NixOs

### Partition

Use partition label to identify partitions

### Install

`nixos-install --flake github:RMTT/machines#{machine name}`

### Deploy

Deploy NixOS hosts using [Colmena](https://github.com/nix-community/colmena):

- Deploy all hosts: `colmena apply`
- Deploy a specific host: `colmena apply --on oracle`
- Build without activating: `colmena build`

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
