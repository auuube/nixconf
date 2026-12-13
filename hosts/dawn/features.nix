{ features, ... }:

{
  imports = with features; [
    limine
    cli
    desktop-apps
    noctalia-greeter
    noctalia
    umbriel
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
