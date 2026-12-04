{ config, ... }:

{
  flake.modules.nixos.git = {
    programs.git = {
      enable = true;

      config = {
        user = {
          name = config.user.fullName;
          email = config.user.email;
        };
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
        url."https://github.com/".insteadOf = [
          "gh:"
          "github:"
        ];
      };
    };
  };
}
