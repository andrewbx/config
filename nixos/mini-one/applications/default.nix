{ config, lib, pkgs, ... }:

let
  user = config.myConfig.user;
  group = config.myConfig.group;
  work = config.myConfig.work;
in
{
  imports = [
    ./forgejo.nix
    ./nginx.nix
    ./srcds.nix
    ./sourcemod.nix
    ./technitium.nix
  ];
}
