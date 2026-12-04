{
  flake.modules.nixos.xdg = { pkgs, ... }: {
    programs.xwayland.enable = true;

    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
    };
  };
}
