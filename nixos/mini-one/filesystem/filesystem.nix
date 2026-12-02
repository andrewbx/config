{ config, pkgs, ... }:
let
  work = config.myConfig.work;
in
{
  # Actually load the drivers
  boot.kernelModules = [ "udf" "isofs" ];
  boot.initrd.availableKernelModules = [ "udf" "isofs" ];

  # Enable kernel support for NTFS, FAT32 and UDF, NFS
  boot.supportedFilesystems = [ "udf" "iso9660" "ntfs" "vfat" "nfs" ];

  # Enable disk automounting daemons
  security.polkit.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.freedesktop.udisks2.filesystem-mount-system" &&
          subject.isInGroup("wheel") &&
          subject.active &&
          subject.local) {
        return polkit.Result.YES;
      }
    });
  '';

 # Default NTFS mount options for user mounts
  environment.etc."udisks2/mount_options.conf".text = ''
    [defaults]
    ntfs_defaults=uid=$UID,gid=$GID,windows_names
    ntfs_allow=uid=$UID,gid=$GID,umask,dmask,fmask,windows_names,nls,exec
  '';

  environment.systemPackages = with pkgs; [
    ntfs3g
    exfatprogs
    file
    udftools
    nfs-utils
    gdu
  ];

  # Filesystem options.
  fileSystems."/" = {
    options = [ 
      "noatime"
    ];
  };

  # Activate swapfile.
  swapDevices = [
    { 
      device = "/var/lib/swapfile";
      size = 2048;
    }
  ];

  # Synology: Docker (Applications)
  fileSystems."${work}/Shared/Docker" = {
    device = "storage-one.devnull.uk:/volume1/Docker";
    fsType = "nfs4";
    options = [
      "_netdev"
      "nfsvers=4.1"
      "noauto"
      "nofail"
      "x-systemd.automount"
      "x-systemd.idle-timeout=600"
      "x-systemd.mount-timeout=10"
    ];
  };

  # Synology: Productivity (Development)
  fileSystems."${work}/Shared/Productivity" = {
    device = "storage-one.devnull.uk:/volume1/Productivity";
    fsType = "nfs4";
    options = [
      "_netdev"
      "nfsvers=4.1"
      "noauto"
      "nofail"
      "x-systemd.automount"
      "x-systemd.idle-timeout=600"
      "x-systemd.mount-timeout=10"
    ];
  };

 # Synology: NetBoot (ISO and PXEBoot)
  fileSystems."/srv/http" = {
    device = "storage-one.devnull.uk:/volume1/NetBoot/HTTP";
    fsType = "nfs4";
    options = [
      "_netdev"
      "nfsvers=4.1"
      "noauto"
      "nofail"
      "x-systemd.automount"
      "x-systemd.idle-timeout=600"
      "x-systemd.mount-timeout=10"
    ];
  };
}
