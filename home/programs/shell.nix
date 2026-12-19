{ pkgs, ... }:

{
  home.file.".config/omarchy-nix/bash-init.sh".text = ''
    # FZF
    eval "$(${pkgs.fzf}/bin/fzf --bash)"
    # Zoxide
    eval "$(${pkgs.zoxide}/bin/zoxide init bash)"
  '';
}
