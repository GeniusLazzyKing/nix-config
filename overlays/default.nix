# overlays/default.nix — 只在这里改包（override / 打补丁），不写任何配置
# 由 modules/nixos/base/overlays.nix 接到 nixpkgs.overlays
_final: _prev: {
  # example = _prev.example.overrideAttrs (old: { patches = old.patches ++ [ ./fix.patch ]; });
}
