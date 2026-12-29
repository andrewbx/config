{ config, pkgs, ... }:

let
  user = config.myConfig.user;
  group = config.myConfig.group;
  work = config.myConfig.work;
in
{
  imports =
    [
      ./dockhand.nix
      ./searxng.nix
      ./freshrss.nix
      ./airprint.nix
      ./vaultwarden.nix
      ./unifi-ns.nix
      ./lms.nix
      ./librenms.nix
      #./ntopng.nix
      #./asterisk.nix
    ];

  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      "userland-proxy" = false;
      "log-driver" = "local";

      "log-opts" = {
        "max-size" = "20m";
        "max-file" = "3";
      };
    };
  };

  systemd.tmpfiles.rules = [
     "d ${work}/Docker 0775 ${user} ${group} -"
  ];
}
