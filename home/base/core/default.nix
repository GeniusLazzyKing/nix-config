# home/base/core/default.nix —— 用户层三端最小环境
{ pkgs, mylib, ... }:

{
  imports = mylib.scanPaths ./.;

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  home.packages = with pkgs; [
    starship
  ];
}
