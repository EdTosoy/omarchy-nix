{ pkgs, ... }:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableBashIntegration = false;
  };

  home.file.".config/omarchy-nix/bash-init.sh".text = ''
    export PATH="$HOME/.nix-profile/bin:$PATH"

    eval "$(${pkgs.fzf}/bin/fzf --bash)"
    eval "$(${pkgs.zoxide}/bin/zoxide init bash)"
    eval "$(${pkgs.direnv}/bin/direnv hook bash)"

    source "$HOME/.config/omarchy-nix/aliases.sh"
  '';
}
