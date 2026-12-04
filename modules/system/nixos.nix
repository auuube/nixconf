{
  config,
  inputs,
  lib,
  ...
}:

let
  features = config.flake.modules.nixos;

  mkHost =
    hostName:
    let
      hostDir = ../../hosts + "/${hostName}";
    in
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit features; };
      modules = [
        (inputs.import-tree hostDir)
        {
          networking.hostName = hostName;
          hardware.facter.reportPath = hostDir + "/facter.json";
        }
      ];
    };
in
{
  flake.lib.tmpfiles = import ../../lib/tmpfiles.nix;

  flake.modules.nixos.base = {
    system.stateVersion = "26.11";

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    programs.nix-ld.enable = true;
  };

  flake.nixosConfigurations = lib.genAttrs [
    "L380"
    "dawn"
  ] mkHost;
}
