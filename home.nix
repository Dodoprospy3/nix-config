{ inputs, pkgs, ... }:

{
  # User information
  home.username = "adam";
  home.homeDirectory = "/home/adam";

  # Home Manager compatibility version
  home.stateVersion = "26.11";

  # User packages
  home.packages = with pkgs; [
    nodejs
    live-server
  ];

  # Environment variables
  home.sessionVariables = {
    EDITOR = "nvim";
  };

  # Home Manager
  programs.home-manager.enable = true;
}

