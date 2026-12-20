#!/usr/bin/env bash

# Desintallation de l'environment git

set -e

BASHRC="$HOME/.bashrc"
INSTALL_DIR="$HOME/.config/wtech-git"

START_MARKER="# >>> W-TECH GIT ENVIRONMENT >>>"
END_MARKER="# <<< W-TECH GIT ENVIRONMENT <<<"

echo ""
echo "=========================================="
echo "       W-TECH GIT ENVIRONMENT"
echo "             UNINSTALLER"
echo "=========================================="

if [[ ! -d "$INSTALL_DIR" ]]; then
    echo "W-Tech Git Environment is not installed."
    exit 0
fi

read -rp "Do you want to uninstall W-Tech Git Environment? (y/n): " answer

if [[ "$answer" != "y" ]]; then
    echo "Uninstallation cancelled."
    exit 0
fi

# Retirer le bloc de Bashrc
if [[ -f "$BASHRC" ]]; then

    TEMP_FILE=$(mktemp)

    awk -v start="$START_MARKER" -v end="$END_MARKER" '
        $0 == start { skip=1; next }
        $0 == end { skip=0; next }
        !skip { print }
    ' "$BASHRC" > "$TEMP_FILE"

    cat "$TEMP_FILE" > "$BASHRC"

    rm -f "$TEMP_FILE"

fi

# Supprimer les modules
rm -rf "$INSTALL_DIR"

echo ""
echo "W-Tech Git Environment successfully removed."
echo ""
echo "Your original Bash configuration backup is preserved at:"
echo "$HOME/.bashrc.wtech-backup"
echo ""
echo "Execute:"
echo "source ~/.bashrc"
echo ""