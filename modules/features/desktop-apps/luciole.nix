{ inputs, ... }:

{
  flake.modules.nixos.desktop-apps = {
    imports = [ inputs.luciole.nixosModules.default ];

    programs.luciole.enable = true;
    services.gvfs.enable = true;
  };
}
