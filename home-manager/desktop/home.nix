{ config, pkgs, ... }:

{
  imports = [ ./software/neovim.nix ./software/zsh.nix ./software/git.nix ];
  home.username = "nixos";
  home.homeDirectory = "/home/nixos";

  home.packages = with pkgs; [
    tree
    ripgrep
    htop
    bat
    google-chrome
    vscode
  ];

  programs.git.enable = true;
  programs.home-manager.enable = true;
  # 自动加载环境
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
  programs.bat.enable = true;
  home.stateVersion = "26.05";
}
