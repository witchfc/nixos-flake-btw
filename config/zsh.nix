{ pkgs, ... }: {

  programs.fish = {
    enable = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake ~/nix/";
      conf = "nvim ~/nix/configuration.nix";
      flake = "nvim ~/nix/flake.nix";
      ff = "fetch";
      ls = "eza --icons";
    };
  };
}
