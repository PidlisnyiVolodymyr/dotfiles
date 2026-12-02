{ config, pkgs, ... }:

{
  # WireGuard & IPSec CLI tools
  environment.systemPackages = with pkgs; [
    wireguard-tools
    strongswan
  ];

  # NetworkManager GUI/CLI plugins for IPSec (IKEv2 / strongSwan & L2TP/IPSec)
  # (WireGuard is supported natively by NetworkManager)
  networking.networkmanager.plugins = with pkgs; [
    networkmanager-strongswan
    networkmanager-l2tp
  ];

  # Required for strongSwan / IPSec config & daemon
  services.strongswan.enable = true;

  # Prevent WireGuard/VPN packets from being dropped by NixOS strict rpfilter
  networking.firewall.checkReversePath = "loose";

  # 3-second stop timeout so IPSec / VPN tunnels never delay reboot or shutdown
  systemd.services.strongswan.serviceConfig.TimeoutStopSec = "3s";
  systemd.services.NetworkManager.serviceConfig.TimeoutStopSec = "3s";
}
