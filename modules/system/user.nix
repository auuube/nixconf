{ config, lib, ... }:

{
  options.user = lib.mkOption {
    type = lib.types.submodule {
      options = {
        username = lib.mkOption { type = lib.types.str; };
        fullName = lib.mkOption { type = lib.types.str; };
        email = lib.mkOption { type = lib.types.str; };
      };
    };
  };

  config = {
    user = {
      username = "aime";
      fullName = "auuube";
      email = "kommanatch@gmail.com";
    };

    flake.modules.nixos.user = {
      users.users.${config.user.username} = {
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
          "dialout"
        ];
      };
    };
  };
}
