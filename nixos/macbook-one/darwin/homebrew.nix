{ ... }:
{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "uninstall";
      extraEnv = {
        HOMEBREW_NO_ANALYTICS = "1";
        HOMEBREW_NO_ENV_HINTS = "1";
      };
    };

    global = {
      brewfile = false;
    };
    
    casks = [
      "codex"
      "antigravity-cli"
      "etcher"
      "brave-browser"
      "bitwarden"
      "ccleaner"
      "eqmac"
      "fs-uae-emulator"
      "fs-uae-launcher"
      "iterm2"
      "steam"
      "synology-drive"
      "utm"
      "winbox"
      "wireshark-app"
      "logi-options+"
      "visual-studio-code"
      "onlyoffice"
      "font-microsoft-office"
      "font-microsoft-aptos"
      "font-microsoft-fluent"
      "macfuse"
      "dbeaver-community"
    ];

    brews = [
      "ancient"
      "bitwarden-cli"
      "e2fsprogs"
      "smartmontools"
      "fs-uae"
      "gnupg"
      "lhasa"
      "mise"
      "openssl@4"
      "sdl3"
      "sdl2-compat"
      "sevenzip"
      "uade"
      "ollama"
      "rdap"
      "removemacai"
      "mtr"
      "libimobiledevice"
      "libimobiledevice-glue"
      "ifuse-mac"
      "fio"
    ];

    taps = [
      {
        name = "colindean/fonts-nonfree";
        trusted = true;
      }

      {
        name = "omlahore/tap";
        trusted = true;
      }

      {
        name = "gromgit/fuse";
        trusted = true;
      }
    ];
  };
}
