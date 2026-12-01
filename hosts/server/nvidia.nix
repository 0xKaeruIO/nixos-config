{ config, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  hardware.graphics.enable = true;

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Wayland 和大部分桌面环境必需
    modesetting.enable = true;

    # 休眠/唤醒后花屏可开启（实验性功能，按需开启）
    powerManagement.enable = false;
    powerManagement.finegrained = false;

    # 内核模块选择（非常关键！）：
    # - RTX 20 / 30 / 40 / 50 系列（Turing 及更新架构）：推荐设为 true（RTX 50 系必须为 true）
    # - GTX 10 系列 / V100（Volta）等旧卡：必须设为 false（使用闭源内核模块）
    open = true;

    # 启用 nvidia-settings 图形配置工具
    nvidiaSettings = false;

    # 驱动版本：常用 stable（默认稳定版）、beta、production、legacy_470 等
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  hardware.nvidia-container-toolkit.enable = true;
  }
