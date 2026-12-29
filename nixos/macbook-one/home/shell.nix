_: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      ignoreDups = true;
      ignorePatterns = [];
      ignoreSpace = true;
      share = true;
      append = false;
      extended = true;
      expireDuplicatesFirst = false;
      findNoDups = false;
      ignoreAllDups = false;
      save = 10000;
      size = 10000;
      saveNoDups = false;
    };

    oh-my-zsh = {
      enable = true;
      theme = "gianu";
      plugins = [
        "git"
        "vscode"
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
        "macos"
        "python"
        "extract"
      ];
    };

    shellAliases = {
      ls = "eza --group --group-directories-first --icons=auto";
      ll = "eza -lh --group --group-directories-first --icons=auto --git";
      la = "eza -lah --group --group-directories-first --icons=auto";
      lt = "eza --tree --level=2 --group --group-directories-first --icons=auto";
      history = "fc -li 1";
    };
  };
}
