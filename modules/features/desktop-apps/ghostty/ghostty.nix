{ self, config, ... }:

{
  flake.modules.nixos.desktop-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ ghostty ];

    systemd.tmpfiles.rules = self.tmpfiles { } {
      "/home/${config.user.username}/.config/ghostty/config.ghostty" = ./config.ghostty;
    };
  };
}
