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

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;     # 灰色历史命令自动补全（按右方向键采纳）
    syntaxHighlighting.enable = true; # 命令输对变绿、输错变红

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [ "git" "sudo" ];     # 连按两次 Esc 自动在行首补 sudo
    };
  };

  home.stateVersion = "26.05";
}
