#!/usr/bin/env bash

# Permet d'ameliorer une bonne gestion des branches dans un repo

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: Not a Git repository."
    exit 1
fi

show_menu() {

    echo ""
    echo "======================================"
    echo "          GIT BRANCH MANAGER"
    echo "======================================"

    echo "1. List branches"
    echo "2. Show current branch"
    echo "3. Create branch"
    echo "4. Switch branch"
    echo "5. Delete local branch"
    echo "6. Return to previous branch"
    echo "0. Exit"

    echo "======================================"

}

while true; do

    show_menu

    read -rp "Select option: " choice

    case "$choice" in

        1)
            git branch -avv
            ;;

        2)
            git branch --show-current
            ;;

        3)
            read -rp "New branch name: " branch

            if [[ -n "$branch" ]]; then
                git switch -c "$branch"
            fi
            ;;

        4)
            read -rp "Branch name: " branch

            if [[ -n "$branch" ]]; then
                git switch "$branch"
            fi
            ;;

        5)
            read -rp "Branch to delete: " branch

            if [[ -n "$branch" ]]; then
                git branch -d "$branch"
            fi
            ;;

        6)
            git switch -
            ;;

        0)
            break
            ;;

        *)
            echo "Invalid option."
            ;;

    esac

done