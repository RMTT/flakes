{
  home-manager,
  nixpkgs-fresh,
  ...
}@inputs:
let
  overlay-ownpkgs =
    platform: final: prev:
    inputs.self.packages.${platform};

  mkHome =
    {
      username,
      homeDirectory,
      platform,
      stateVersion,
      extraModules ? [ ],
    }:
    home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs-fresh {
        system = platform;
        config.allowUnfree = true;
      };
      modules = [
        {
          nixpkgs.overlays = [
            (overlay-ownpkgs platform)
          ];
          programs.home-manager.enable = true;
        }
        { home.stateVersion = stateVersion; }
        inputs.nur.modules.homeManager.default
        inputs.sops-nix.homeManagerModules.sops
        inputs.rex.homeManagerModules.default
        {
          home.username = username;
          home.homeDirectory = homeDirectory;
        }
      ]
      ++ extraModules;
    };
in
{
  rmt = mkHome {
    username = "rmt";
    homeDirectory = "/Users/rmt";
    platform = "aarch64-darwin";
    stateVersion = "26.11";
    extraModules = [
      inputs.self.homeModules.base
      inputs.self.homeModules.darwin
    ];
  };
}
