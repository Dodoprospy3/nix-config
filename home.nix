{ inputs, pkgs, ... }:

{
  # User information
  home.username = "adam";
  home.homeDirectory = "/home/adam";

  # Home Manager compatibility version
  home.stateVersion = "26.11";

  # User packages
  home.packages = [
  ];

  # Dotfiles management
  xdg.configFile = {
    "ghostty".source = ./dotfiles/ghostty;
    "hypr".source = inputs.hyprdots;
    "nvim".source = inputs.nvimrc;
    "quickshell".source = inputs.quickshell-config;
    "tmux".source = inputs.tmux-conf;
  };

  # Environment variables
  home.sessionVariables = {
    EDITOR = "nvim";
  };

  # Home Manager
  programs.home-manager.enable = true;
}
