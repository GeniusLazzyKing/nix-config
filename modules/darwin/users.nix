# modules/darwin/users.nix — macOS 系统用户（登录账户与家目录）
{ myvars, ... }:

{
  # macOS 的系统级操作（激活脚本、sudo 域）要归属到一个真实用户
  system.primaryUser = myvars.username;

  # 用户名沿用 vars/，家目录是 macOS 的 /Users/<username>
  users.users.${myvars.username}.home = "/Users/${myvars.username}";
}
