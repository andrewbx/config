{ config, pkgs, ... }:

let
  user = config.myConfig.user;
  group = config.myConfig.group;
  work = config.myConfig.work;
in
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  systemd.tmpfiles.rules = [
    "d ${work}/VM 0755 ${user} ${group} -"
  ];

  boot.kernelParams = [
    # "intel_iommu=on"
    # "iommu=pt"
  ];

  imports = [
    ./qemu.nix
  ];
}
