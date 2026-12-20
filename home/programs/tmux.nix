{ config, ... }:

{
  # Declarative tmux configuration.
  home.file.".config/tmux/tmux.conf".source =
    ../../config/tmux/tmux.conf;

  # Project sessionizer.
  home.file.".local/bin/tmux-sessionizer" = {
    source = ../../scripts/tmux-sessionizer;
    executable = true;
  };

  home.sessionPath = [
    "${config.home.homeDirectory}/.local/bin"
  ];
}
