{ ... }:

{
  programs.starship = {
    enable = true;

    settings = {
      add_newline = true;
      command_timeout = 200;
      format = "$directory$git_branch$git_commit$git_status$character";

      character = {
        error_symbol = "[✗](bold red)";
        success_symbol = "[❯](bold blue)";
      };

      directory = {
        truncation_length = 2;
        truncation_symbol = "…/";
        repo_root_style = "bold";
        repo_root_format = "[$repo_root]($repo_root_style)[$path]($style)[$read_only]($read_only_style) ";
      };

      git_branch = {
        format = " [$branch]($style) ";
        style = "bold";
        symbol = " ";
      };

      git_commit = {
        commit_hash_length = 7;
        format = "[$hash]($style) ";
        style = "dimmed";
      };

      git_status = {
        format = "[$all_status$ahead_behind]($style)";
        style = "bold";
        ahead = "[⇡\${count}](blue) ";
        diverged = "[⇕⇡\${ahead_count}⇣\${behind_count}](yellow) ";
        behind = "[⇣\${count}](yellow) ";
        conflicted = "[](red) ";
        up_to_date = "[](green) ";
        untracked = "[?](cyan) ";
        modified = "[](yellow) ";
        stashed = "";
        staged = "[+](green) ";
        renamed = "[»](cyan) ";
        deleted = "[✘](red) ";
      };
    };
  };
}
