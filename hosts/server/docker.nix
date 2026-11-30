
{ config, lib, pkgs, modulesPath, ... }:

{

  virtualisation.docker = {
    enable = true;
# 定期自动清理无用的镜像和容器（防止 /nix 或 /var 爆满）
    autoPrune = {
      enable = true;
      dates = "weekly";
    };
# 配置 daemon.json（例如镜像加速、代理、存储驱动等）
    daemon.settings = {
      registry-mirrors = [ 
        "https://docker.1panel.top"
        "https://docker.m.daocloud.io"
        "https://docker.1ms.run"
        "https://docker.ketches.cn"
      ];
    };
  };

}
