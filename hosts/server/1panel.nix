{ config, pkgs, ... }:

{
  # 1. 启用 Docker
  virtualisation.docker.enable = true;

  # 2. 声明式运行 1Panel 容器
  virtualisation.oci-containers = {
    backend = "docker";
    containers."1panel" = {
      image = "moelin/1panel:v2.5.1"; # 也可锁定具体版本号，如 moelin/1panel:v2.5.1
      autoStart = true;
      extraOptions = [
        "--network=host"
        "--label=createdBy=Apps"
      ];
      volumes = [
        "/var/run/docker.sock:/var/run/docker.sock"
        "/var/lib/1panel:/var/lib/1panel" # 宿主机与容器路径必须保持一致！
      ];
      environment = {
        TZ = "Asia/Shanghai";
        PORT = "17365";
        BASE_DIR = "/var/lib/1panel";
        # username 实际上是不生效的,这里只是记了个默认值
        USERNAME = "1panel";
        PASSWORD = "change_me_after_login"; # 首次登录后请在面板内修改密码
        ENTRANCE = "guagua";
      };
    };
  };

  # 3. 放行 1Panel 访问端口
  networking.firewall.allowedTCPPorts = [ 17365 ];

  # 如果不想打开网页去修改用户名和密码,那么可以使用两行命令直接修改
  # sudo docker exec -it 1panel 1pctl update username
  # sudo docker exec -it 1panel 1pctl update password
}
