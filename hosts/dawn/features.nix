{ features, ... }:

{
  imports = with features; [
    limine
    cli
    desktop
    desktop-apps
    flatpak
    fonts
    git
    nvim
    nvidia
    audio
    bluetooth
    disko
    networkmanager
    nix
    user
    zram
  ];
}
