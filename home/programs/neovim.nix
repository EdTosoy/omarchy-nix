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
    # TypeScript / JavaScript
    typescript
    typescript-language-server
    vscode-langservers-extracted
    angular-language-server
    tailwindcss-language-server

    # Python
    python314
    basedpyright
    ruff
    uv

    # Go
    gopls

    # Lua / Nix
    lua-language-server
    nil

    # Other language servers
    bash-language-server
    yaml-language-server
    marksman
    dockerfile-language-server
    docker-compose-language-service
    prisma-language-server

    # Formatters
    prettierd
    stylua
    nixfmt
    shfmt

    # Linters
    shellcheck
  ];
}
