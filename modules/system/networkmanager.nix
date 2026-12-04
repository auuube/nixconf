{
  flake.modules.nixos.networkmanager = {
    networking.networkmanager.enable = true;
    hardware.facter.detected.dhcp.enable = false;
  };
}
