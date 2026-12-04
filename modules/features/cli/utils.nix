{
  flake.modules.nixos.cli-utils = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      fzf
      fishPlugins.fzf-fish
      eza
      ripgrep
      lazygit
    ];
  };
}
