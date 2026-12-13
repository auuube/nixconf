{ inputs, ... }:

{
  flake.modules.nixos.desktop-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vicinae
      nautilus
      loupe

      inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    ];
  };
}
