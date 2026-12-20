#!/usr/bin/env bash

# Permet d'identifier les fichiers non suivi et propose un nettoyage pas totalements sécurisé (Atention : Pas securise a 100%)

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: Not a Git repository."
    exit 1
fi

echo "======================================"
echo "          GIT CLEANUP"
echo "======================================"

echo ""
echo "Untracked files and directories:"
git clean -nd

echo ""
echo "Ignored files and directories:"
git clean -ndX

echo ""
echo "Nothing has been deleted."

if [[ "$1" == "--apply" ]]; then

    echo ""
    echo "WARNING: This operation permanently deletes untracked files."

    read -rp "Continue? (yes/no): " confirmation

    if [[ "$confirmation" == "yes" ]]; then
        git clean -fd
        echo "Cleanup completed."
    else
        echo "Cleanup cancelled."
    fi

elif [[ "$1" == "--apply-ignored" ]]; then

    echo ""
    echo "WARNING: This operation permanently deletes ignored files."

    read -rp "Continue? (yes/no): " confirmation

    if [[ "$confirmation" == "yes" ]]; then
        git clean -fdX
        echo "Ignored files cleanup completed."
    else
        echo "Cleanup cancelled."
    fi

else

    echo ""
    echo "Usage:"
    echo "  git-cleanup.sh          Preview"
    echo "  git-cleanup.sh --apply  Delete untracked files"
    echo "  git-cleanup.sh --apply-ignored  Delete ignored files"

fi

echo "======================================"