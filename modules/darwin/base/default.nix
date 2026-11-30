# modules/darwin/base/default.nix — macOS 系统基线：与机器无关、所有 mac 共享
# （nix.gc、flakes 开关、unfree 策略……;hostname / 系统偏好等机器相关项留在 hosts/<host>/）
{ ... }:

{
  # nix-darwin 不会从 NixOS 那套默认值继承:flakes 要显式打开
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # macOS 上不少包是 unfree 或有 license 限制(如 claude-code)
  nixpkgs.config.allowUnfree = true;

  # 自动 GC:NixOS 侧在 hosts/t430/nix.nix 里配,mac 侧在这里兜底
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 14d";
  };
}
