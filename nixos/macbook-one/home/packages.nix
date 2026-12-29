{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      irssi
      eza
      vivid
      vim
      git
      btop
      htop
      inetutils
      qrencode
      jq
      gh
      wget
      gnupg
      tree
      ripgrep
      curl
      oh-my-zsh
      tshark
      nerd-fonts.fira-code
      nerd-fonts.fira-mono
      nerd-fonts.jetbrains-mono
      nerd-fonts.hack
      nmap
      zstd
      opencode
      fastfetch
      cliamp
    ];
  };
}
