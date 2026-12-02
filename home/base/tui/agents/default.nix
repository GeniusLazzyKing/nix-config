# home/base/tui/agents/default.nix — AI agent 工具聚合
{ mylib, ... }:

{
  imports = mylib.scanPaths ./.;
}
