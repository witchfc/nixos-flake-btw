{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vim
    fish
    docker
    qbittorrent
    unzip
    wget
    git
    eza
    python3
    fastfetch
    swaybg
    swaynotificationcenter
    btop
    telegram-desktop
    niri
    cmus
    tree
    cowsay
    pcmanfm
    rofi
    neovim
    kitty
    vlc
    swayimg
    swaylock
    vlc
    home-manager
    bat
    xwayland-satellite
    nur.repos.trev.helium
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
    noto-fonts
  ];
}
