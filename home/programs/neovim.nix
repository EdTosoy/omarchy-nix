{ pkgs, config, ... }:

{
  home.file.".config/nvim".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/projects/omarchy-nix/nvim";

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  home.packages = with pkgs; [
    typescript
    typescript-language-server
    vscode-langservers-extracted
    angular-language-server
    tailwindcss-language-server
    lua-language-server
    nil
    gopls
    basedpyright
    ruff
    bash-language-server
    yaml-language-server
    marksman
    dockerfile-language-server
    docker-compose-language-service
    prisma-language-server

    prettierd
    stylua
    nixfmt
    shfmt
    shellcheck
  ];
}
