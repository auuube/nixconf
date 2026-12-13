{ inputs, ... }:

{
  flake.modules.nixos.umbriel = { pkgs, ... }: {
    imports = [ inputs.umbriel.nixosModules.default ];

    programs = {
      umbriel.enable = true;
      xwayland.enable = true;
    };

    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
    };
  };
}
