{
  flake.modules.nixos.limine = {
    boot.loader = {
      efi.canTouchEfiVariables = true;
      limine = {
        enable = true;
        efiSupport = true;
        maxGenerations = 3;
      };
    };
  };
}
