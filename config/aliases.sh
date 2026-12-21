#!/usr/bin/env bash

#  les aliases pour les commandes gits


alias gs='git status -sb'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias gf='git fetch --all --prune'
alias gcl='git clone'

alias gd='git diff'
alias gds='git diff --staged'

alias gl='git log --oneline -10'
alias glog='git log --graph --oneline --decorate --all'

alias gb='git branch'
alias gba='git branch -a'

alias gst='git stash'
alias gpop='git stash pop'
alias gstl='git stash list'

alias gtag='git tag'
alias grem='git remote -v'

alias gundo='git reset --soft HEAD~1'

alias gclean-preview='git clean -nd'