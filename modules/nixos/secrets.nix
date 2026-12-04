# modules/nixos/secrets.nix — agenix 接线（NixOS 桌面）
# 约定：密钥密文放私有 mysecrets 仓库；本文件只声明“哪些密钥、给谁读”。
# 当前阶段：只接线与开关，尚未声明任何 age.secrets（等私有仓库建好再填）。
{
  config,
  lib,
  inputs,
  myvars,
  pkgs,
  ...
}:

let
  cfg = config.modules.secrets;
in
{
  imports = [
    inputs.agenix.nixosModules.default
  ];

  options.modules.secrets = {
    desktop.enable = lib.mkEnableOption "agenix secrets for desktop hosts";
  };

  config = lib.mkIf cfg.desktop.enable {
    # agenix 命令行工具
    environment.systemPackages = [
      inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    # 用本机 SSH host 私钥在 switch/开机时解密
    age.identityPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];

    # 声明密钥的样板（建好私有仓库后取消注释并改路径）：
    #
    # age.secrets."wifi-password" = {
    #   file = "${inputs.mysecrets}/desktop/wifi-password.age";
    #   mode = "0400";
    #   owner = "root";
    # };
    #
    # age.secrets."nix-access-tokens" = {
    #   file = "${inputs.mysecrets}/desktop/nix-access-tokens.age";
    #   mode = "0400";
    #   owner = myvars.username;
    # };
    age.secrets = {
      deepseek-api-key = {
        # 上游: secrets 私有仓库(flake input mysecrets),只放 age 密文
        file = "${inputs.mysecrets}/secrets/deepseek-api-key.age";
        path = "/run/agenix/deepseek-api-key";
        mode = "0400";
        owner = myvars.username;
      };
    };
  };
}
