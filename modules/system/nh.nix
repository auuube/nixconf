{
  flake.modules.nixos.nh = {
    programs.nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 3";
      flake = "/home/aime/nixconf";
    };

    programs.fish.shellAbbrs = {
      sw = "nh os switch";
      upd = "nh os switch --update";
    };
  };
}
