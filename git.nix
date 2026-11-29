{pkgs, ...}:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "ricedev";
        email = "2064338943@qq.com";
      };
      init.defaultBranch = "main";
    };
  };
}

