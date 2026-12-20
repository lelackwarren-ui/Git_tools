#!/usr/bin/env bash

#Afficher les informations d'un repo git grace à une alias

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: You are not inside a Git repository."
    exit 1
fi

echo "======================================"
echo "          GIT REPOSITORY INFO"
echo "======================================"

echo "Repository : $(basename "$(git rev-parse --show-toplevel)")"
echo "Root       : $(git rev-parse --show-toplevel)"
echo "Branch     : $(git branch --show-current)"
echo "Commit     : $(git rev-parse --short HEAD)"

echo ""
echo "REMOTE INFORMATION"
git remote -v

echo ""
echo "REPOSITORY STATUS"
git status -sb

echo ""
echo "LAST COMMIT"
git log -1 --format="Author : %an%nDate   : %ad%nMessage: %s" --date=short

echo "======================================"