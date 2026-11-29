{ config, pkgs, inputs, ... }:

{
  home.username = "zelio";
  home.homeDirectory = "/home/zelio";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
  ];
  xdg.configFile."niri" = {
    source = ./dotfiles/niri;
    recursive = true;
  };
  programs.home-manager.enable = true;
}
