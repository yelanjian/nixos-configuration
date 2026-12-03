{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.username = "zelio";
  home.homeDirectory = "/home/zelio";
  home.stateVersion = "26.05";

  xdg.configFile."niri/config.kdl".source = ./config/niri/config.kdl;
  xdg.configFile."kitty/kitty.conf".source = ./config/kitty/kitty.conf;

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    settings = ./config/noctalia/config.toml;
  };

  home.packages = with pkgs; [
  ];

  xdg.userDirs = {
  enable = true;
  createDirectories = true;
  };

  programs.home-manager.enable = true;
}
