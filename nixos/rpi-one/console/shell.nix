{ config, pkgs, ... }:

let
  shellAliases = {
    ls = "eza --group --group-directories-first --icons=auto";
    ll = "eza -lh --group --group-directories-first --icons=auto --git";
    la = "eza -lah --group --group-directories-first --icons=auto";
    lt = "eza --tree --level=2 --group --group-directories-first --icons=auto";
    history = "fc -li 1";
  };
in
{
  programs.zsh.shellAliases = shellAliases;
  programs.bash.shellAliases = shellAliases;

  environment.systemPackages = with pkgs; [
    zsh
    bash
  ];

  # Shell(s) configuration.
  programs.zsh = {
    enable = true;
    enableLsColors = true;
    autosuggestions.enable = true;
    zsh-autoenv.enable = true;
    syntaxHighlighting.enable = true;

    ohMyZsh = {
      enable = true;
      theme = "gianu";
      plugins = [
        "git"
        "gh"
        "sudo"
        "command-not-found"
        "colored-man-pages"
        "docker"
        "kubectl"
        "npm"
        "node"
        "history"
        "rust"
        "terraform"
        "python"
        "extract"
      ];
    };
  };

  # Add zsh to /etc/shells so it's recognized.
  environment.shells = with pkgs; [ zsh ];
  environment.interactiveShellInit = ''
    export EZA_COLORS="da=38;5;245:uu=38;5;245:gu=38;5;245";
    export LS_COLORS="$(vivid generate nord)"
    HISTFILE="$HOME/.zsh_history"
    HISTSIZE=10000
    SAVEHIST=10000

    setopt HIST_FCNTL_LOCK
    setopt HIST_IGNORE_DUPS
    setopt HIST_IGNORE_SPACE
    setopt SHARE_HISTORY
    setopt EXTENDED_HISTORY
  '';

  # Set Zsh as default user shell.
  users.defaultUserShell = pkgs.zsh;
}
