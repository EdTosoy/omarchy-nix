{ pkgs, ... }:

{
  home.username = "jie";
  home.homeDirectory = "/home/jie";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
