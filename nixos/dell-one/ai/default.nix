{ config, lib, pkgs, ... }:

let
  user = config.myConfig.user;
  group = config.myConfig.group;
  work = config.myConfig.work;
in
{
  environment.systemPackages = [
    (pkgs.callPackage ./antigravity-cli.nix {})
  ];

  imports = [
    ./ollama.nix
    ./codex.nix
  ];

  programs.nix-ld = {
    enable = true;
  };
}
