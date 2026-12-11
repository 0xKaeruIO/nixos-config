{ config, pkgs, ... }:

{
  imports = [ 
  ./hardware-configuration.nix
  ./network.nix
  ./docker.nix
  ./nginx.nix
  ./1panel.nix
  ./nvidia.nix
  ];

  # 1. 引导：仅写入 /dev/sda1，绝对不修改主板 UEFI NVRAM
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = false;
  boot.initrd.availableKernelModules = [ "sd_mod" "ahci" "nvme" ];
  boot.kernelParams = [ "panic=30" ];

  services.openssh = {
    enable = true;
    ports = [ 1422 ];
    settings = {
#      PermitRootLogin = "prohibit-password";
      PermitRootLogin = "yes";
      PasswordAuthentication = true;
    };
  };

# 这里写SSH密钥
#  users.users.root.openssh.authorizedKeys.keys = [
#  ];

# 这个是用来给临时的nixos使用的,如果nixos没有启动成功,会在10分钟后自动重启并且恢复ubuntu
# ubuntu使用   grub-reboot "NixOS (SDA)" && reboot 命令实现单次启动到nixos,而不是永久切换,ubuntu作为备用生产环境
  # 5. 保命机制：开机 10 分钟后自动重启回原 Ubuntu（SSH 连上后手动取消）
#  systemd.services.rollback-reboot = {
#    description = "Auto-reboot back to Ubuntu if test is not confirmed";
#    serviceConfig = {
#      Type = "oneshot";
#      ExecStart = "${pkgs.systemd}/bin/systemctl reboot";
#    };
#  };
#  systemd.timers.rollback-reboot = {
#    wantedBy = [ "timers.target" ];
#    timerConfig = {
#      OnBootSec = "10min";
#      Unit = "rollback-reboot.service";
#    };
#  };

  # 6. 基础环境与中科大源
  time.timeZone = "Asia/Shanghai";
  nix.settings = {
    substituters = [
      "https://mirrors.ustc.edu.cn/nix-channels/store"
      "https://cache.nixos.org/"
    ];
    experimental-features = [ "nix-command" "flakes" ];
  };
  # 允许unfree packages
  nixpkgs.config.allowUnfree = true;


  environment.systemPackages = with pkgs; [
    neovim
    git 
    curl 
    htop 
    parted 
    efibootmgr
    pciutils 
    nix-ld
    net-tools
    upx
    ripgrep
    fd
    tmux
    opencode
    gcc
    gfortran
    cmake
    gnumake
    nvidia-container-toolkit
    nvidia-modprobe
    openssl
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      zlib
      stdenv.cc.cc.lib
    ];
  };
  programs.zsh.enable = true;
  # 默认使用zsh shell
  users.users.root.shell = pkgs.zsh;
  system.stateVersion = "26.05";
}
