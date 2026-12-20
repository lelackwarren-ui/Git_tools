#!/usr/bin/env bash

# Afficher l'historique des commits dans un repo git

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: Not a Git repository."
    exit 1
fi

echo "======================================"
echo "          GIT HISTORY"
echo "======================================"

case "$1" in

    --graph)
        git log --graph --oneline --decorate --all
        ;;

    --all)
        git log --oneline --all
        ;;

    --author)
        if [[ -z "$2" ]]; then
            echo "Usage: git-history.sh --author NAME"
            exit 1
        fi

        git log --author="$2" --oneline
        ;;

    --file)
        if [[ -z "$2" ]]; then
            echo "Usage: git-history.sh --file FILE"
            exit 1
        fi

        git log --oneline -- "$2"
        ;;

    *)
        git log --oneline -20
        ;;

esac

echo "======================================"