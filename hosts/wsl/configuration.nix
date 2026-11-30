# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL

{ config, lib, pkgs, ... }:

{
  #imports = [
    # include NixOS-WSL modules
  #  <nixos-wsl/modules>
  #];

  wsl.enable = true;
  # 默认用户名
  wsl.defaultUser = "nixos";
  # 不引入windows的路径
  wsl.interop.includePath = true;
  # 开启nix command 和 flakes,剩下的配置主要使用flakes和home manager了
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.hostPlatform = "x86_64-linux";
  environment.systemPackages = with pkgs; [
    git
    tree
    zsh
    wget
    curl
    upx
    # 启用neovim,neovim的配置交给了home manager
    neovim
#    oh-my-zsh
 ];

  programs.zsh.enable = true;
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      zlib
      stdenv.cc.cc.lib
    ];
  };
  users.users.nixos.shell = pkgs.zsh;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
