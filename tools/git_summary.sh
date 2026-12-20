#!/usr/bin/env bash

# Resume tous les commits éffectuer sur un repo

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: Not a Git repository."
    exit 1
fi

echo "======================================"
echo "          GIT SUMMARY"
echo "======================================"

echo ""
echo "Current branch:"
git branch --show-current

echo ""
echo "Modified files:"
git diff --name-only

echo ""
echo "Staged files:"
git diff --cached --name-only

echo ""
echo "Untracked files:"
git ls-files --others --exclude-standard

echo ""
echo "Commit count:"
git rev-list --count HEAD

echo ""
echo "Repository size:"
du -sh "$(git rev-parse --show-toplevel)" 2>/dev/null

echo ""
echo "======================================"