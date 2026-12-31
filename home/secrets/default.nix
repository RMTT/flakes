{ config, ... }:
{
  sops.age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
  sops.defaultSopsFile = ./keys.yaml;
}
