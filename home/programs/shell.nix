{ pkgs, ... }:

{
  home.file.".config/omarchy-nix/bash-init.sh".text = ''
    export PATH="$HOME/.nix-profile/bin:$PATH"

    eval "$(${pkgs.fzf}/bin/fzf --bash)"
    eval "$(${pkgs.zoxide}/bin/zoxide init bash)"

    source "$HOME/.config/omarchy-nix/aliases.sh"
  '';
}
