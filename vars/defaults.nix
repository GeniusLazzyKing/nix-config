# vars/defaults.nix — 全局不变量：所有机器共享、极少变化的值
# 约定：模块里一律引用 myvars.*，不写字面值
{
  username     = "zzy";
  userfullname = "zzy";
  githubUser   = "GeniusLazzyKing";
  useremail    = "175595557+GeniusLazzyKing@users.noreply.github.com";
  timeZone     = "Asia/Shanghai";
  stateVersion = "26.05";

  # nix-darwin 用的是整数版本号(与 NixOS 的 "26.05" 字符串不是一回事)
  # 装机时取 `darwin-rebuild` 提示的值,别随手加
  darwinStateVersion = 6;
}
