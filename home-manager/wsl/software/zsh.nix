{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    initContent = ''
      setopt PROMPT_SUBST
      nix_shell_info() {
        if [[ -n "$IN_NIX_SHELL" ]]; then
          if [[ -n "$DIRENV_DIR" ]]; then
            echo "%F{cyan}[direnv:nix]%f "
          else
            echo "%F{magenta}[nix-shell]%f "
          fi
        fi
      }
      PROMPT='$(nix_shell_info)'"$PROMPT"
    '';
    autosuggestion.enable = true;     # 灰色历史命令自动补全（按右方向键采纳）
    shellAliases = {
      cat="bat";
    };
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
