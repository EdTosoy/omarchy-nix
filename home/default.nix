{ ... }:

{
  home.username = "jie";
  home.homeDirectory = "/home/jie";

  home.stateVersion = "26.11";

  imports = [
    ./programs/packages.nix
    ./programs/shell.nix
    ./programs/neovim.nix
    ./programs/aliases.nix
    ./programs/tmux.nix
    ./programs/ghostty.nix
    ./programs/qutebrowser.nix
    ./programs/hidden-apps.nix
    ./programs/claude-code.nix
    ./xkb.nix
    ./hyprland.nix
    ./cursor.nix
  ];

  programs.home-manager.enable = true;
}
