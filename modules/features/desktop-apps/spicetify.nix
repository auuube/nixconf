{ inputs, ... }:

{
  flake.modules.nixos.desktop-apps = { pkgs, ... }: {
    imports = [ inputs.spicetify-nix.nixosModules.spicetify ];

    programs.spicetify =
      let
        spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
      in
      {
        enable = true;
        enabledExtensions = with spicePkgs.extensions; [
          spicyLyrics
          volumePercentage
        ];
      };
  };
}
