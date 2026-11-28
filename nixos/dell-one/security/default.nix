{ config, lib, pkgs, ... }:

let
  user = config.myConfig.user;
  group = config.myConfig.group;
  work = config.myConfig.work;
in
{
  imports = [
    ./security-os.nix
    ./security-tools.nix
  ];
}
