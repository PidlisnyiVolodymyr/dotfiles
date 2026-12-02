{ config, pkgs, ... }:

{
  # Wayland compositor (SwayFX for rounded corners & blur)
  programs.sway.enable = true;
  programs.sway.package = pkgs.swayfx;
  programs.dconf.enable = true;

  # Fix giant default cursor across Wayland/XWayland/GTK
  environment.sessionVariables = {
    XCURSOR_THEME = "Adwaita";
    XCURSOR_SIZE = "20";
    QT_QPA_PLATFORM = "wayland;xcb";
  };

  # Login screen (greetd + tuigreet)
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd sway";
      user = "greeter";
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };

  # Audio (PipeWire)
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # GPU acceleration & codecs
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Fonts
  fonts.packages = [
    pkgs.nerd-fonts.jetbrains-mono
  ];
}
