{ config, pkgs, ... }:

{
  # Bootloader
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";
  boot.loader.grub.useOSProber = true;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Timezone & Locale
  time.timeZone = "Europe/Kyiv";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "uk_UA.UTF-8";
    LC_IDENTIFICATION = "uk_UA.UTF-8";
    LC_MEASUREMENT = "uk_UA.UTF-8";
    LC_MONETARY = "uk_UA.UTF-8";
    LC_NAME = "uk_UA.UTF-8";
    LC_NUMERIC = "uk_UA.UTF-8";
    LC_PAPER = "uk_UA.UTF-8";
    LC_TELEPHONE = "uk_UA.UTF-8";
    LC_TIME = "uk_UA.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # User
  users.users."vp" = {
    isNormalUser = true;
    description = "Volodymyr Pidlisnyi";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # Bash autocomplete + clean prompt & smart cd (0 background RAM)
  programs.bash = {
    completion.enable = true;
    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza -la --icons --group-directories-first";
      cat = "bat --style=plain";
    };
    interactiveShellInit = ''
      # History improvements
      shopt -s histappend
      HISTCONTROL=ignoreboth:erasedups
      HISTSIZE=10000
      HISTFILESIZE=20000

      # Smart cd (z) & fast prompt (starship)
      eval "$(zoxide init bash)"
      eval "$(starship init bash)"
    '';
  };

  # Fast compressed RAM swap
  zramSwap.enable = true;

  # Keep /nix/store clean automatically
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
}
