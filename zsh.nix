{ pkgs, ... }:
{

    programs.zsh = {
      oh-my-zsh = {
         enable = true;
         theme = "robbyrussell";
         plugins = [ "git" "sudo" ];     # 连按两次 Esc 自动在行首补 sudo
       };
     };
   }
