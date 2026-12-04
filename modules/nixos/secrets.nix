{
  inputs,
  config,
  lib,
  pkgs,
  myvars,
  ...
}:
with lib;
let
  cfg = config.modules.secrets;

  # 与参考仓库一致的两档权限
  high_security = {
    mode = "0500";
    owner = "root";
  };
  user_readable = {
    mode = "0500";
    owner = myvars.username;
  };
in
{
  imports = [
    inputs.agenix.nixosModules.default
  ];

  options.modules.secrets = {
    desktop.enable = mkEnableOption "NixOS Secrets for Desktops";
  };

  config = mkIf cfg.desktop.enable {
    environment.systemPackages = [
      inputs.agenix.packages."${pkgs.stdenv.hostPlatform.system}".default
    ];

    # age 原生支持 OpenSSH 私钥作 identity，因此和参考仓库一样直接指主机私钥，
    # 不用 ssh-to-age 转换。
    age.identityPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];

    age.secrets = {
      "deepseek-api-key" = {
        file = "${inputs.mysecrets}/secrets/deepseek-api-key.age";
      }
      // user_readable;
    };
  };
}
