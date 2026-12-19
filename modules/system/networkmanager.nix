{
  flake.modules.nixos.networkmanager = {
    networking = {
      networkmanager = {
        enable = true;
        wifi.backend = "iwd";
      };
      wireless.iwd = {
        enable = true;
        settings = {
          Network.EnableIPv6 = true;
          Settings.AutoConnect = true;
        };
      };
    };
    hardware.facter.detected.dhcp.enable = false;
  };
}
