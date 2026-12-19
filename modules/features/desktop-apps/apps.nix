{ inputs, ... }:

{
  flake.modules.nixos.desktop-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vicinae
      nautilus
      loupe
      equibop

      inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    ];
  };
}
