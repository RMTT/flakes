{
  home-manager,
  nixpkgs,
  nur,
  sops-nix,
  self,
  ...
}:
{
  rmt = home-manager.lib.homeManagerConfiguration {
    pkgs = import nixpkgs {
      system = "aarch64-darwin";
      config.allowUnfree = true;
    };
    modules = [
      nur.modules.homeManager.default
      sops-nix.homeManagerModules.sops
      self.homeModules.base
      self.homeModules.darwin
      {
        programs.home-manager.enable = true;
        home = {
          username = "rmt";
          homeDirectory = "/Users/rmt";
          stateVersion = "26.11";
        };
      }
    ];
  };
}
