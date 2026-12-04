{
  inputs,
  config,
  lib,
  myvars,
  pkgs,
  ...
}:
let
  cfg = config.modules.secrets;

  highSecurity = {
    mode = "0400";
    owner = "root";
  };

  userReadable = {
    mode = "0400";
    owner = myvars.username;
  };
in
{
  imports = [
    inputs.agenix.nixosModules.default
  ];

  options.modules.secrets = {
    desktop.enable = lib.mkEnableOption "NixOS secrets for desktop hosts";
  };

  config = lib.mkIf cfg.desktop.enable {
    # 安装 agenix 命令行工具
    environment.systemPackages = [
      inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    # 使用本机 SSH Host 私钥在开机/switch 时自动解密
    age.identityPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];

    age.secrets = {
      # 已创建：DeepSeek API key（仅用户可读）
      "deepseek-api-key" = {
        file = "${inputs.mysecrets}/secrets/deepseek-api-key.age";
      }
      // userReadable;

      # 示例 1：仅 root/系统服务可读（创建好对应 .age 文件后取消注释）
      # "wifi-password" = {
      #   file = "${inputs.mysecrets}/secrets/wifi-password.age";
      # } // highSecurity;

      # 示例 2：普通用户可读（例如给 Home Manager 或命令行工具读取）
      # "nix-access-tokens" = {
      #   file = "${inputs.mysecrets}/secrets/nix-access-tokens.age";
      # } // userReadable;
    };
  };
}
