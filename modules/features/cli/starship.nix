{
  flake.modules.nixos.cli = {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;
      transientPrompt.enable = true;
    };
  };
}
