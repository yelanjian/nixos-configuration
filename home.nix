{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.username = "zelio";
  home.homeDirectory = "/home/zelio";
  home.stateVersion = "26.05";

  # Niri 配置：切到 NixOS 复制默认配置到 config/niri/config.kdl 后，取消下面这一行注释
  # xdg.configFile."niri/config.kdl".source = ./config/niri/config.kdl;

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    settings = ./config/noctalia/config.toml;
  };

  home.packages = with pkgs; [
  ];

  programs.home-manager.enable = true;
}
