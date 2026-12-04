{
  flake.modules.nixos.starship = {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;
      transientPrompt.enable = true;
    };
  };
}
