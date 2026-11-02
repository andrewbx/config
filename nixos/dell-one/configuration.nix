# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./common.nix
      ./filesystem/filesystem.nix
      ./networking/network.nix
      ./security/security-os.nix
      ./security/security-tools.nix
      ./virtualisation/virtualisation.nix
      ./containers/containers.nix
      ./console/shell.nix
      ./hardware/nvidia.nix
      ./gui/gnome.nix
      ./applications/amiga.nix
      ./applications/office.nix
      ./applications/steam.nix
      ./applications/cdrtools.nix
      ./applications/vice.nix
      ./applications/zx.nix
      ./applications/mame.nix
      ./applications/romvault.nix
      ./applications/srcds.nix
      ./applications/sourcemod.nix
      ./ai/ollama.nix
    ];

  # Nix Settings.
  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "root" "andrew" ];
    substituters = [
      "https://cache.nixos.org"
      "https://cache.nixos-cuda.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  # Generation history.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than +10";
  };

  # GRUB boot settings.
  boot = {
    loader.grub = {
      enable = true;
      device = "/dev/sda"; 
      useOSProber = false;
      splashImage = null;
      backgroundColor = null;

      theme = pkgs.stdenv.mkDerivation {
        pname = "distro-grub-themes";
        version = "3.1";
        src = pkgs.fetchFromGitHub {
          owner = "AdisonCavani";
          repo = "distro-grub-themes";
          rev = "v3.1";
          hash = "sha256-ZcoGbbOMDDwjLhsvs77C7G7vINQnprdfI37a9ccrmPs=";
        };
        installPhase = "cp -r customize/nixos $out";
      };
    };

    initrd.verbose = false;
    consoleLogLevel = 3;
    kernelParams = [ 
      "quiet" 
      "splash" 
      "boot.shell_on_fail" 
      "rd.systemd.show_status=auto" 
      "udev.log_level=3"
    ];
  };

  boot.tmp.useTmpfs = true;

  boot.extraModprobeConfig = ''
    options cfg80211 ieee80211_regdom=GB
    options rtw89_core disable_lps_deep=y
    options rtw89_usb disable_aspm=y
  '';

  hardware.enableRedistributableFirmware = true;
  hardware.enableAllFirmware = true;
  hardware.wirelessRegulatoryDatabase = true;
  hardware.usb-modeswitch.enable = true;

  # systemd journald.
  services.journald.extraConfig = ''
    Storage=volatile
  '';

  systemd.services.systemd-udev-settle.enable = false;
  systemd.targets.network-online.enable = false;
  systemd.services.NetworkManager-wait-online.enable = false;

  # Set your time zone.
  time.timeZone = "Europe/London";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "gb";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "uk";

  # Font configuration
  fonts.fontconfig = {
    antialias = true;

    hinting = {
      enable = true;
      style = "slight";
    };

    subpixel.rgba = "none";
  };

  # Enable fontDir
  fonts.fontDir.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    wireplumber.extraConfig = {
      "10-mtk-flfr" = {
        "monitor.alsa.rules" = [
          {
            matches = [
              { "node.name" = "~alsa_output.usb-Soundcraft_Soundcraft_Signature_12_MTK.*"; }
            ];
            actions = {
              "update-props" = {
                "audio.position" = "AUX0,AUX1,AUX2,AUX3,AUX4,AUX5,AUX6,AUX7,AUX8,AUX9,FL,FR";
              };
            };
          }
        ];
      };
    };
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = false;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."andrew" = {
    isNormalUser = true;
    uid = 1027;
    description = "Andrew";
    extraGroups = [ "networkmanager" "wheel" "storage" "disk" "cdrom" ];
    packages = with pkgs; [
      #
    ];
  };

  # Install firefox.
  programs.firefox.enable = false;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    iw
    vim
    usbutils
    bitwarden-desktop
    bitwarden-cli
    iotop
    sqlite
    bat
    screen
    btop
    eza
    vivid
    git
    htop
    hdparm
    jq
    jetbrains-mono
    fastfetch
    file-roller
    _7zz
    zip
    unzip
    vim
    smartmontools
    ddrescue
    pavucontrol
    alsa-utils
    pulseaudio
    wireplumber
    vscodium
    neovim
    pciutils
    gparted
    python3
    python3Packages.pip
    lm_sensors
    nvme-cli
    lsof
    dmidecode
    inxi
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = false;
    ports = [ 822 ];
    settings = {
      X11Forwarding = true;
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # Performance and Storage Optimizations.
  services.fstrim.enable = true;
  zramSwap = {
    enable = true;
    algorithm = "lz4";
    memoryPercent = 25;
  };
  documentation.nixos.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?
}
