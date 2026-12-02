{ config, pkgs, lib, ... }:
{
  services.nginx = {
    enable = true;

    additionalModules = [
      pkgs.nginxModules.fancyindex
    ];

    virtualHosts."pxe.local" = {
      root = "/srv/http";
      locations."/" = {
        extraConfig = ''
          fancyindex on;
          fancyindex_exact_size off;
          fancyindex_localtime on;
          fancyindex_default_sort name;
          fancyindex_show_dotfiles off;
          charset UTF-8;
        '';
      };
    };
  };

  systemd.tmpfiles.rules = [
    "d /srv/http 0755 root root -"
  ];

  networking.firewall.allowedTCPPorts = [ 80 ];
}
