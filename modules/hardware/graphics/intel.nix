{
  flake.modules.nixos.intel =
    { pkgs, ... }:
    {
      services.xserver.videoDrivers = [ "modesetting" ];

      hardware.graphics = {
        enable = true;
        extraPackages = with pkgs; [
          intel-media-driver
          libvdpau-va-gl
          intel-compute-runtime
        ];
      };
    };
}
