{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ripgrep
    tree
    fzf
    zoxide
    pnpm
  ];
}
