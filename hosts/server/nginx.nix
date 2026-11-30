{ config, pkgs, ... }:
{

  environment.systemPackages = [ pkgs.nginx ];

  networking.firewall.allowedTCPPorts = [ 5555 ];
  networking.firewall.a

  services.nginx = {
    enable = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    virtualHosts."_" = {
# 仅启用 SSL，并使用自定义的 5555 端口
      onlySSL = true;
      http2 = true; # gRPC 需要 HTTP/2（NixOS 默认也是 true，这里显式写明）

        listen = [
        { addr = "0.0.0.0"; port = 5555; ssl = true; }
# 如需同时监听 IPv6，取消下面这行注释：
# { addr = "[::]"; port = 5555; ssl = true; }
        ];

# 自签名证书路径
        sslCertificate = "/var/lib/nginx-certs/cert.pem";
        sslCertificateKey = "/var/lib/nginx-certs/key.pem";

        extraConfig = ''
          client_max_body_size 1024M;
        '';

        locations = {
          "/" = {
            proxyPass = "http://localhost:8051";
# 自动生成 proxy_http_version 1.1、Upgrade 和 Connection 头
            proxyWebsockets = true;
          };

          "/jy_remote.SshxService/Channel" = {
            extraConfig = ''
              grpc_pass grpc://localhost:8051;
            '';
          };
        };
    };
  };

}

# mkdir -p /var/lib/nginx-certs
# chown -R nginx:nginx /var/lib/nginx-certs
# openssl req -x509 -nodes -days 3650 -newkey rsa:2048 -keyout /var/lib/nginx-certs/key.pem -out /var/lib/nginx-certs/cert.pem -subj /
