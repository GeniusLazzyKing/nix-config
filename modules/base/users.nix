# modules/base/users.nix — 跨平台用户基线（对齐参考仓库模块）
{ myvars, ... }:

{
  users.users.${myvars.username} = {
    description = myvars.userfullname;
  };
}
