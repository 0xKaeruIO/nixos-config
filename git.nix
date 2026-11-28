{pkgs, ...}:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "ricedev";
        email = "你的邮箱@example.com";
      };
      init.defaultBranch = "main";
    };
  };
}

