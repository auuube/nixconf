{
  self,
  inputs,
  config,
  ...
}:

{
  flake.modules.nixos.desktop = {
    imports = [ inputs.noctalia.nixosModules.default ];

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };

    systemd.tmpfiles.rules = self.tmpfiles { } {
      "/home/${config.user.username}/.config/noctalia/noctalia-config.toml" = ./noctalia-config.toml;
    };
  };
}
