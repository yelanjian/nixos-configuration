{ config, pkgs, inputs, ... }:

{
  home.username = "zelio";
  home.homeDirectory = "/home/zelio";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
  ];

  programs.home-manager.enable = true;
}
