{ config, pkgs, ... }:

{
  imports = [
    /etc/nixos/hardware-configuration.nix
    modules/packages.nix
    modules/nvf.nix
    modules/swap.nix
    modules/network.nix
    modules/graphics.nix
  ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  #  boot.loader.grub.useOSProber = true;

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "Europe/Minsk";

  i18n.defaultLocale = "en_US.UTF-8";

  programs.niri.enable = true;
  programs.fish.enable = true;
  programs.neovim.enable = true;

  users.users.witch = {
    shell = pkgs.fish;
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  services.displayManager = {
    ly.enable = true;
    defaultSession = "niri";
  };

  system.stateVersion = "26.05"; # Did you read the comment?

}
