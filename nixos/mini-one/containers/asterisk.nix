{ config, lib, pkgs, ... }:

let
  work = config.myConfig.work;
in
{
  # Asterisk container
  virtualisation.oci-containers = {
    backend = "docker";

    containers.asterisk = {
      image = "andrius/asterisk:22";
      hostname = "asterisk";
      serviceName = "asterisk";
      autoStart = true;

      extraOptions = [
        "--network=host"
        "--add-host=asterisk:172.16.16.253"
      ];

      volumes = [
        "${work}/Docker/Asterisk/config:/etc/asterisk"
        "asterisk-data:/var/lib/asterisk"
        "asterisk-log:/var/log/asterisk"
        "asterisk-spool:/var/spool/asterisk"
      ];
    };
  };

  systemd.services.asterisk.serviceConfig = {
    TimeoutStopSec = "40s";

    ExecStop = lib.mkForce
      "${config.virtualisation.docker.package}/bin/docker stop --time=30 asterisk || true";
  };

  networking.firewall = {
    allowedUDPPorts = [
      5060
      5061
    ];

    allowedUDPPortRanges = [
      { from = 10000; to = 10100; }
    ];  
  };
}
