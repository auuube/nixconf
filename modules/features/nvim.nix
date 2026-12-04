{
  flake.modules.nixos.nvim = { pkgs, ... }: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };

    environment.systemPackages = with pkgs; [
      tree-sitter
      gcc
      nodejs_26
      nixd
      deadnix
      statix
      nixfmt
    ];
  };
}
