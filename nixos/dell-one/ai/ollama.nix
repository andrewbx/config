{ config, pkgs, lib, ... }:

let
  work = config.myConfig.work;
  aiDir = "${work}/AI";

  unstablePkgs = import <nixos-unstable> {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };

  cuda12 = unstablePkgs.cudaPackages_12_9;

  ollamaPascal = unstablePkgs.ollama-cuda.override {
    cudaPackages = cuda12;
    cudaArches = [ "61" ];
  };
in
{
  services.ollama = {
    enable = true;
    package = ollamaPascal;

    host = "127.0.0.1";
    port = 11434;

    modelsDir = "${aiDir}/ollama/models";

    user = "ollama";
    group = "ollama";

    environmentVariables = {
      OLLAMA_NUM_PARALLEL = "1";
      OLLAMA_MAX_LOADED_MODELS = "1";
    };
  };

  systemd.tmpfiles.rules = [
    "d ${aiDir} 0755 root root - -"
    "d ${aiDir}/ollama 0755 root root - -"
    "d ${aiDir}/ollama/models 0750 ollama ollama - -"
  ];

  systemd.services.ollama = {
    unitConfig.requiresMountsFor = [ "${aiDir}/ollama/models" ];
    after = [ "local-fs.target" ];
  };
}
