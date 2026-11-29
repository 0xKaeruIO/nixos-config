{ config, pkgs, ... }:

{
  imports = [ ./neovim.nix ./zsh.nix ./git.nix ];
  home.username = "nixos";
  home.homeDirectory = "/home/nixos";

  home.packages = with pkgs; [
    tree
    ripgrep
    htop
  ];

  programs.git.enable = true;
  programs.home-manager.enable = true;
  # 自动加载环境
  programs.direnv.enable = true;
  home.stateVersion = "26.05";
}
