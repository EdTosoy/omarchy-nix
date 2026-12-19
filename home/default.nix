{ ... }:

{
  home.username = "jie";
  home.homeDirectory = "/home/jie";

  home.stateVersion = "26.11";

  imports = [
    ./programs/packages.nix
  ];

  programs.home-manager.enable = true;
}
