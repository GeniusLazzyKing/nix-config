# modules/nixos/secrets.nix — agenix（形状对齐参考仓库 ryan4yin/nix-config）
# 参数 `agenix` / `mysecrets` 可直接使用，因为 lib/nixosSystem.nix 把 flake inputs
# 摊进了 specialArgs（inputs // { inherit inputs mylib myvars; }）。
{
  agenix,
  config,
  lib,
  mysecrets,
  myvars,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.modules.secrets;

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
    agenix.nixosModules.default
  ];

  options.modules.secrets = {
    desktop.enable = mkEnableOption "NixOS Secrets for Desktops";

    preservation.enable = mkEnableOption "whether use preservation and ephemeral root file system";
  };

  config = mkIf cfg.desktop.enable {
    environment.systemPackages = [
      agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    # 若更换了 identity，需要用新私钥重新加密所有密文
    age.identityPaths =
      if cfg.preservation.enable then
        [
          # 开机就要能解密，所以用真实路径（带 /persistent/ 前缀）
          "/persistent/etc/ssh/ssh_host_ed25519_key"
        ]
      else
        [
          "/etc/ssh/ssh_host_ed25519_key"
        ];

    age.secrets = {
      # DeepSeek API key（用户可读，供 opencode 等读取）
      "deepseek-api-key" = {
        file = "${mysecrets}/secrets/deepseek-api-key.age";
      }
      // user_readable;

      # 示例：仅系统服务可读
      # "wifi-password" = {
      #   file = "${mysecrets}/secrets/wifi-password.age";
      # } // high_security;
    };
  };
}
