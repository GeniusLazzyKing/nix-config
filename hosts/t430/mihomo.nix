# hosts/t430/mihomo.nix — 原生 mihomo（先只开 HTTP 代理 7890，不开 TUN）
{ ... }:
{
  modules.networking.mihomo.enable = true;
}
