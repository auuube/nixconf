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

  flake.nixosConfigurations = lib.genAttrs [
    "L380"
    "dawn"
  ] mkHost;
}
