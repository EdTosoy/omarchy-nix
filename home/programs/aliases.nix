{ ... }:

{
  home.file.".config/omarchy-nix/aliases.sh".text = ''
    # General
    alias nix-clean='sudo "$(command -v nix-collect-garbage)"'
    alias nix-clean-all='sudo "$(command -v nix-collect-garbage)" -d'
    alias nrs='home-manager switch --flake "$HOME/projects/omarchy-nix#jie"'

    # Git
    alias gs='git status'
    ga() { git add .; }
    alias gc='git commit -m'
    alias gp='git push'
    alias gpff='git pull --ff-only'
    alias gm='git merge'
    alias gf='git fetch'
    alias glo='git log --oneline --graph --decorate'

    # Git branches
    alias gb='git branch'
    alias gco='git checkout'
    alias gcb='git checkout -b'

    # Git rebase
    alias grb='git rebase'
    alias grbi='git rebase -i'
    alias grc='git rebase --continue'
    alias gra='git rebase --abort'

    # Git cherry-pick and revert
    alias gcp='git cherry-pick'
    alias grev='git revert'

    # Git reset and recovery
    alias grs='git reset --soft HEAD~1'
    alias grl='git reflog'

    # Git stash
    alias gst='git stash'
    alias gstm='git stash -m'
    alias gstp='git stash pop'
    alias gstl='git stash list'

    # Git worktree
    alias gwta='git worktree add'
    alias gwtl='git worktree list'
    alias gwtr='git worktree remove'

    # Git bisect
    alias gbs='git bisect start'
    alias gbsg='git bisect good'
    alias gbsb='git bisect bad'
    alias gbsr='git bisect reset'

    # Git inspect
    alias grm='git remote'
    alias gd='git diff'
    alias gsh='git show'
    alias gcf='git cat-file -p'

    # Terraform
    alias tf='terraform'
    alias tfi='terraform init'
    alias tfp='terraform plan'
    alias tfa='terraform apply'
    alias tfd='terraform destroy'
    alias tfv='terraform validate'
    alias tff='terraform fmt'
    alias tffr='terraform fmt -recursive'
    alias tfo='terraform output'
    alias tfs='terraform state'
    alias tfsl='terraform state list'
    alias tfw='terraform workspace'
    alias tfwl='terraform workspace list'
    alias tfws='terraform workspace select'
    alias tfc='terraform console'
    alias tfg='terraform graph'
    alias tfsh='terraform show'

    # Navigation
    alias ..='cd ..'
    alias ...='cd ../..'

    # Development
    alias v='nvim'
    alias nx='pnpm nx'
    alias grep='rg'
    alias ls='eza --icons'
    alias ll='eza -al --icons'
    alias la='eza -A --icons'
    alias ts='tmux-sessionizer'
    alias tks='tmux kill-server'
  '';
}
