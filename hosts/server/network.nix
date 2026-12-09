
{ config, pkgs, ... }:

{

  # 2. 网卡等硬件固件（Realtek r8169 必需）
  hardware.enableRedistributableFirmware = true;

  # 3. 网络：按 MAC 写死静态 IP 192.168.1.118，避免 DHCP 飘移导致 DMZ 失效
  networking.hostName = "nixos-server";
  networking.useDHCP = false;
  networking.useNetworkd = true;

  services.resolved.enable = true;

  systemd.network.enable = true;
  systemd.network.wait-online.enable = false;
  systemd.network.networks."10-lan" = {
    matchConfig.MACAddress = "00:e0:70:64:43:63";
    address = [ "192.168.1.118/24" ];
    routes = [
      { Gateway = "192.168.1.101"; }
    ];
    dns = [ "223.5.5.5" "119.29.29.29" "1.1.1.1" ];
    networkConfig = {
      DHCP = "no";
      IPv6AcceptRA = "no";
    };
  };

  # 4. 防火墙与 SSH（端口 1422，仅公钥登录）
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 
  # ssh port
  1422
  # remote
  8051
  # file server
  82
  #ddns go
  9876
  # zed
  9867
  ];
}
