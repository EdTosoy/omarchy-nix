{ pkgs, ... }:

{
  home.file.".config/omarchy-nix/bash-init.sh".text = ''
    # Prefer Nix-managed CLI tools
    export PATH="$HOME/.nix-profile/bin:$PATH"

    # FZF
    eval "$(${pkgs.fzf}/bin/fzf --bash)"

    # Zoxide
    eval "$(${pkgs.zoxide}/bin/zoxide init bash)"
  '';
}
