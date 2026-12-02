# home/base/core/default.nix —— 用户层三端最小环境
{ pkgs, ... }:

{
  imports = [
    ../../../modules/home/kitty
    ../../../modules/home/git
    ../../../modules/home/fish
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  home.packages = with pkgs; [
    starship
  ];
}
