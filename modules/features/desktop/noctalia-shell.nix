{ inputs, ... }:

{
  flake.modules.nixos.noctalia-shell = {
    imports = [ inputs.noctalia.nixosModules.default ];

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };
}
