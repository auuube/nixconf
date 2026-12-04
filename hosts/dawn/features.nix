{ features, ... }:

{
  imports = [
    features.common
    features.limine
    features.disko
    features.networkmanager
    features.nvidia
    features.zram
  ];
}
