{ ... }: {

  imports = [
    config/kitty.nix
    config/zsh.nix
    config/git.nix
    config/swaylock.nix
  ];
  home = {
    username = "witch";
    homeDirectory = "/home/witch";
    stateVersion = "26.11";
  };
}
