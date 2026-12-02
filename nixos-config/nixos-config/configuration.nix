{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/system.nix
    ./modules/desktop.nix
    ./modules/packages.nix
    ./modules/services.nix
    ./modules/vpn.nix
    ./modules/dev.nix
  ];

  # Do NOT change after initial install
  system.stateVersion = "26.05";
}
