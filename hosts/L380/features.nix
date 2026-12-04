{ features, ... }:

{
  imports = with features; [
    base
    limine
    disko
    intel
    audio
    bluetooth
    cachix
    flatpak
    networkmanager
    nh
    xdg
    zram
    ghostty
    noctalia-greeter
    noctalia-shell
    umbriel
    zen
    fish
    nvim
    starship
    cli-utils
    zoxide
    git
  ];
}
