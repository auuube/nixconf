{ self, ... }: {
  flake.modules.nixos.desktop-apps = { config, pkgs, ... }: {
    environment.systemPackages = with pkgs; [ ghostty ];
  };
}
