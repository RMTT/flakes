{
  self,
  ...
}@inputs:
let
  overlay-ownpkgs =
    system: final: prev:
    inputs.self.packages.${system};

  ownModules = builtins.attrValues (import ./modules);
  commonModules = ownModules ++ [
    inputs.nur.modules.nixos.default
    inputs.sops-nix.nixosModules.sops
    inputs.home-manager.nixosModules.home-manager
    inputs.disko.nixosModules.disko
    inputs.determinate.nixosModules.default
    (
      { config, lib, ... }:
      {
        nixpkgs.overlays = [ (overlay-ownpkgs config.nixpkgs.hostPlatform.system) ];
        nix.registry = lib.mkForce (lib.mapAttrs (_: value: { flake = value; }) inputs);
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          sharedModules = [
            inputs.sops-nix.homeManagerModules.sops
            inputs.rex.homeManagerModules.default
            {
              home.stateVersion = lib.mkDefault config.system.stateVersion;
            }
          ];
        };
      }
    )
  ];

  mkNixOS =
    name:
    {
      nixpkgs ? inputs.nixpkgs,
      extraModules ? [ ],
    }:
    nixpkgs.lib.nixosSystem {
      modules =
        commonModules
        ++ extraModules
        ++ [
          ./hosts/${name}
          {
            networking.hostName = name;
          }
        ];
    };
in
{
  oracle = mkNixOS "oracle" {
    extraModules = [
      {
        home-manager.users.mt = self.homeModules.server;
      }
    ];
  };
  kube-runner = mkNixOS "kube-runner" {
    extraModules = [
      {
        home-manager.users.mt = self.homeModules.server;
      }
    ];
  };
}
