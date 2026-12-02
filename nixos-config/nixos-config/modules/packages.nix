{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  # Allow standard prebuilt Linux binaries (e.g., antigravity-cli)
  programs.nix-ld.enable = true;

  # Editors
  programs.neovim = {
    enable = true;
    defaultEditor = false;
  };

  environment.systemPackages = with pkgs; [
    # Wayland & desktop utilities
    foot
    fuzzel
    waybar
    mako
    swaybg               # wallpapers
    swaylock
    swayidle
    wl-clipboard         # Wayland clipboard
    cliphist             # clipboard history
    grim                 # screenshots
    slurp                # region selector
    satty                # Lightshot-like screenshot annotator
    gammastep            # night light
    playerctl            # media keys
    udiskie              # USB auto-mount tray
    polkit_gnome         # GUI auth prompt
    networkmanagerapplet # Wi-Fi tray icon
    adwaita-icon-theme   # clean cursors & GTK icons
    libnotify            # notify-send for scripts
    pavucontrol
    easyeffects          # AI mic noise suppression & EQ
    brightnessctl

    # Media & document viewers
    ffmpeg-full
    mpv
    vlc
    imv
    zathura

    # Editors, file manager & CLI helpers (0 background RAM)
    micro
    yazi
    btop
    powertop             # inspect battery power draw
    zoxide               # smart cd (z)
    starship             # fast git/venv-aware prompt
    eza                  # modern ls
    bat                  # syntax-highlighted cat
    aria2
    git
    p7zip
    unzip
    fd
    ripgrep
    fzf
    jq
    poppler-utils

    # Desktop apps
    librewolf
    zed-editor
    remmina
    calls                # GNOME Calls (SIP client)
  ];
}
