{ pkgs, ... }:

{
  home.file.".config/nvim" = {
    source = ../../nvim;
    recursive = true;
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  home.packages = with pkgs; [
    # Language servers
    typescript
    typescript-language-server
    vscode-langservers-extracted
    angular-language-server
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

    # Formatters and utilities
    prettierd
    stylua
    nixfmt
    shfmt
    shellcheck
  ];
}
