{ ... }:
{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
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
      "font-microsoft-office"
      "font-microsoft-aptos"
      "font-microsoft-fluent"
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
      "removemacai"
    ];

    taps = [
      "colindean/fonts-nonfree"
      "omlahore/tap"
    ];
  };
}
