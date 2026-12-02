{ config, lib, pkgs, ... }:

let
  user = config.myConfig.user;
  group = config.myConfig.group;
  work = config.myConfig.work;
in
{
  imports = [
    ./network.nix
    ./ssh.nix
    ./snmp.nix
    ./pxeboot.nix
  ];
}
