{ ... }:
{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      upgrade = true;
      cleanup = "uninstall";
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
    ];

    brews = [
      "ancient"
      "bitwarden-cli"
      "e2fsprogs"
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
    ];

    taps = [
      "cloudflare/cloudflare"
    ];
  };
}
