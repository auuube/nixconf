{ self, ... }: {
  flake.modules.nixos.ghostty = { config, pkgs, ... }: {
    environment.systemPackages = with pkgs; [ ghostty ];
  };
}
