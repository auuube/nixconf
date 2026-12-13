{
  flake.modules.nixos.cli = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      fzf
      fishPlugins.fzf-fish
      ripgrep
      eza
      unzip
      unrar
    ];
    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
