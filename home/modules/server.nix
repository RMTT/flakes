{ lib, ... }:
{
  # Personal Rex server via systemd user service.
  # Requires user lingering to stay running across logouts:
  # enabled declaratively on NixOS via `users.users.<name>.linger = true`,
  # or imperatively on non-NixOS Linux via `loginctl enable-linger`.
  programs.rex.enable = true;
  services.rex.enable = true;

  # home-manager writes ~/.ssh/config only when this is on,
  # and programs.rex adds the SSH fallback guard to it.
  programs.ssh = {
    enable = lib.mkDefault true;
    enableDefaultConfig = lib.mkDefault false;
  };
}
