{ config, ... }:

{
  flake.modules.nixos.fish = { pkgs, ... }: {
    programs.fish = {
      enable = true;

      shellAbbrs = {
        v = "$EDITOR";
        c = "clear";
      };

      interactiveShellInit = ''
        set -g fish_greeting
      '';
    };

    users.users.${config.user.username}.shell = pkgs.fish;
  };
}
