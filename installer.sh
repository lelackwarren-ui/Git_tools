#

# 6. Fichier `installer.sh`

#Ce script automatise toute l'installation.

#Il :
#- Vérifie les dépendances.
#- Sauvegarde `.bashrc`.
#- Copie les modules dans `~/.config/wtech-git`.
#- Ajoute le chargement automatique.
#- Évite les doublons.
#- Préserve les autres configurations.

#
#!/usr/bin/env bash

# ==========================================
# W-TECH GIT ENVIRONMENT INSTALLER
# ==========================================

set -e

INSTALL_DIR="$HOME/.config/wtech-git"
BASHRC="$HOME/.bashrc"
BACKUP="$HOME/.bashrc.wtech-backup"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

START_MARKER="# >>> W-TECH GIT ENVIRONMENT >>>"
END_MARKER="# <<< W-TECH GIT ENVIRONMENT <<<"

echo ""
echo "=========================================="
echo "       W-TECH GIT ENVIRONMENT"
echo "              INSTALLER"
echo "=========================================="

# Vérification Bash
if [[ -z "${BASH_VERSION:-}" ]]; then
    echo "Error: Bash is required."
    exit 1
fi

# Vérification Git
if ! command -v git >/dev/null 2>&1; then
    echo "Git is not installed."

    read -rp "Install Git now? (y/n): " answer

    if [[ "$answer" == "y" ]]; then
        sudo apt update
        sudo apt install git -y
    else
        exit 1
    fi
fi

# Vérification des dossiers
for directory in config tools themes docs; do
    if [[ ! -d "$SCRIPT_DIR/$directory" ]]; then
        echo "Error: Missing directory $directory"
        exit 1
    fi
done

# Sauvegarde du Bashrc
if [[ ! -f "$BASHRC" ]]; then
    touch "$BASHRC"
fi

if [[ ! -f "$BACKUP" ]]; then
    cp "$BASHRC" "$BACKUP"
fi

# Création du dossier d'installation
mkdir -p "$INSTALL_DIR"

# Copie des modules
cp -r "$SCRIPT_DIR/config" "$INSTALL_DIR/"
cp -r "$SCRIPT_DIR/tools" "$INSTALL_DIR/"
cp -r "$SCRIPT_DIR/themes" "$INSTALL_DIR/"

# Permissions
find "$INSTALL_DIR" -type f -name "*.sh" -exec chmod +x {} \;

# Nettoyer une ancienne installation dans Bashrc
TEMP_FILE=$(mktemp)

awk -v start="$START_MARKER" -v end="$END_MARKER" '
    $0 == start { skip=1; next }
    $0 == end { skip=0; next }
    !skip { print }
' "$BASHRC" > "$TEMP_FILE"

cat "$TEMP_FILE" > "$BASHRC"
rm -f "$TEMP_FILE"

# Ajouter le chargement automatique
cat >> "$BASHRC" <<'EOF'

# >>> W-TECH GIT ENVIRONMENT >>>
export WTECH_GIT_HOME="$HOME/.config/wtech-git"

if [[ -d "$WTECH_GIT_HOME" ]]; then

    source "$WTECH_GIT_HOME/config/colors.sh"
    source "$WTECH_GIT_HOME/config/aliases.sh"

    # Select theme
    source "$WTECH_GIT_HOME/themes/default.sh"

    # Git prompt
    source "$WTECH_GIT_HOME/config/prompt.sh"

    # Bash completion
    source "$WTECH_GIT_HOME/config/completion.sh"

    # W-Tech Git Tools
    ginfo() {
        bash "$WTECH_GIT_HOME/tools/git-info.sh" "$@"
    }

    gsummary() {
        bash "$WTECH_GIT_HOME/tools/git-summary.sh" "$@"
    }

    gbranch() {
        bash "$WTECH_GIT_HOME/tools/git-branch.sh" "$@"
    }

    gcleanup() {
        bash "$WTECH_GIT_HOME/tools/git-cleanup.sh" "$@"
    }

    ghistory() {
        bash "$WTECH_GIT_HOME/tools/git-history.sh" "$@"
    }

fi
# <<< W-TECH GIT ENVIRONMENT <<<
EOF

echo ""
echo "Installation completed successfully!"
echo ""
echo "Installation directory:"
echo "$INSTALL_DIR"

echo ""
echo "Run the following command:"
echo ""
echo "source ~/.bashrc"

echo ""
echo "=========================================="
echo "Tools by Warren Kenji LELACK

   Don't forget to star the repo! Thanks !!!
"
