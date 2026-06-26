{ config, pkgs, ... }: {

  programs.kitty = {
    enable = true;
    themeFile = "Catppuccin-Mocha";
    settings = {
      enable_audio_bell = "no";
      font_family = "Iosevka Nerd Font Mono";
      font_size = 16;
      background_opacity = "0.7";
    };
  };
}
