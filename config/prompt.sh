#!/usr/bin/env bash

# Une complementation automatique des commandes git

wgt_git_prompt() {

    local branch
    local status
    local ahead=0
    local behind=0
    local indicator=""

    # Vérifier si le dossier est un repository Git
    branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null) || {
        branch=$(git rev-parse --short HEAD 2>/dev/null) || return
    }

    # Récupérer l'état des fichiers
    status=$(git status --porcelain --untracked-files=normal 2>/dev/null)

    # Détecter les modifications
    if [[ -n "$status" ]]; then

        if echo "$status" | grep -q '^A\|^.A\|^M\|^.M\|^D\|^.D\|^R\|^.R'; then
            indicator="${indicator}*"
        fi

        if echo "$status" | grep -q '^??'; then
            indicator="${indicator}?"
        fi

        if echo "$status" | grep -q '^UU\|^AA\|^DD'; then
            indicator="${indicator}!"
        fi
    fi

    # Vérifier les commits en avance et en retard
    if git rev-parse --abbrev-ref '@{upstream}' >/dev/null 2>&1; then

        local counts

        counts=$(git rev-list --left-right --count HEAD...@{upstream} 2>/dev/null)

        ahead=$(awk '{print $1}' <<< "$counts")
        behind=$(awk '{print $2}' <<< "$counts")

        [[ "$ahead" -gt 0 ]] && indicator="${indicator}↑${ahead}"
        [[ "$behind" -gt 0 ]] && indicator="${indicator}↓${behind}"

    fi

    # Choisir la couleur
    local color="$WGT_GREEN"

    if [[ "$indicator" == *"!"* ]]; then
        color="$WGT_RED"
    elif [[ "$indicator" == *"*"* || "$indicator" == *"?"* ]]; then
        color="$WGT_YELLOW"
    fi

    # Afficher la branche
    echo -e " ${WGT_CYAN}[${color}${branch}${indicator}${WGT_CYAN}]${WGT_RESET}"

}
wgt_update_prompt() {

    local git_info=""

    git_info=$(wgt_git_prompt)

    PS1="${WGT_PROMPT_USER}\u@\h${WGT_PROMPT_RESET}:${WGT_PROMPT_PATH}\w${WGT_PROMPT_RESET}${git_info}\n\$ "
}

# Actualiser le prompt avant chaque commande
if [[ -n "${BASH_VERSION:-}" && $- == *i* ]]; then

    case ";${PROMPT_COMMAND:-};" in
        *";wgt_update_prompt;"*) ;;
        *)
            PROMPT_COMMAND="${PROMPT_COMMAND:+${PROMPT_COMMAND};}wgt_update_prompt"
            ;;
    esac

fi