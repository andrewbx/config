{ config, pkgs, ... }:

{
  programs.virt-manager.enable = true;

  virtualisation.libvirtd = {
    enable = true;

    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
      vhostUserPackages = with pkgs; [
        virtiofsd
        virglrenderer
      ];
    };
  };

  virtualisation.libvirtd.allowedBridges = [
    "virbr0"
  ];

  virtualisation.spiceUSBRedirection.enable = true;

  environment.systemPackages = with pkgs; [
    qemu_kvm
    virt-manager
    libguestfs
    OVMF
  ];
}
