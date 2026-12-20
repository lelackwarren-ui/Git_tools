#!/usr/bin/env bash

# Auto-completion dans bash

# Charger la complétion Bash si disponible
if ! shopt -oq posix; then

    if [[ -f /usr/share/bash-completion/bash_completion ]]; then
        source /usr/share/bash-completion/bash_completion
    fi

fi

# Charger la complétion Git
if [[ -f /usr/share/bash-completion/completions/git ]]; then
    source /usr/share/bash-completion/completions/git
fi

# Complétion pour les branches
_wgt_branch_completion() {

    local branches

    branches=$(git branch --format='%(refname:short)' 2>/dev/null)

    COMPREPLY=( $(compgen -W "$branches" -- "${COMP_WORDS[COMP_CWORD]}") )

}

complete -F _wgt_branch_completion gco