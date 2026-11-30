# tests/default.nix — 求值自检用例（只求值、不构建）
#
# 手动跑：
#   nix eval .#nixosConfigurations.t430.config.system.stateVersion
#   nix eval .#nixosConfigurations.t430.config.home-manager.users.zzy.home.stateVersion
#
# 接 CI：在 outputs 里暴露 checks 后由 `nix flake check` 执行（见 .github/workflows/check.yml）
{
  # 用例占位：断言主机清单中的机器都能求值
}
