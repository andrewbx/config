{ config, lib, pkgs, ... }:

let
  user = config.myConfig.user;
  group = config.myConfig.group;
  work = config.myConfig.work;
in
{
  imports = [
    ./amiga.nix
    ./office.nix
    ./steam.nix
    ./cdrtools.nix
    ./vice.nix
    ./zx.nix
    ./mame.nix
    ./romvault.nix
    ./srcds.nix
    ./sourcemod.nix
  ];
}
