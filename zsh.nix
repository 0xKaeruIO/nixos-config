{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;     # 灰色历史命令自动补全（按右方向键采纳）
      syntaxHighlighting.enable = true; # 命令输对变绿、输错变红
      oh-my-zsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [ 
          "git" "sudo"
        ];     # 连按两次 Esc 自动在行首补 sudo
      };
  };
}
