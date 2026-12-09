{ config, pkgs, nixvim, ... }:

{
  imports = [ 
    ./software/neovim.nix
    ./software/zsh.nix
    ./software/git.nix
  ];
  home.username = "root";
  home.homeDirectory = "/root";

  home.packages = with pkgs; [
    tree
    ripgrep
    htop
    bat
    steamcmd
    steam
    zed
    nixfmt
    nixd
    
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
  programs.zsh.enable = true;
  
  
  home.stateVersion = "26.05";
}
