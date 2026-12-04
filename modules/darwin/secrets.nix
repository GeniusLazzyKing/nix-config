# modules/darwin/secrets.nix — agenix 接线（macOS）
# 与 modules/nixos/secrets.nix 对称。macOS 的 host key 需已生成：
#   sudo ssh-keygen -A   （若 /etc/ssh/ssh_host_ed25519_key 不存在）
# 未确认存在前不要 enable，否则 activation 里的 agenix 会报错。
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
    inputs.agenix.darwinModules.default
  ];

  options.modules.secrets = {
    desktop.enable = lib.mkEnableOption "agenix secrets for desktop hosts (darwin)";
  };

  config = lib.mkIf cfg.desktop.enable {
    environment.systemPackages = [
      inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    age.identityPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];

    # macOS 上 environment.etc 对 mode/owner 支持不全，密钥路径直接用 agenix 的 path，
    # 例如：path = "/etc/agenix/<name>";
    age.secrets = { };
  };
}
