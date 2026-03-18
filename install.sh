#!/usr/bin/env bash
set -euo pipefail

REPO="https://github.com/sazardev/navi-cheats.git"
CHEATS_DIR="${HOME}/.local/share/navi/cheats"

echo "==> Installing sazardev/navi-cheats"

# Check if navi is installed
if ! command -v navi &>/dev/null; then
    echo "    navi not found. Installing..."
    if command -v paru &>/dev/null; then
        paru -S --noconfirm navi
    elif command -v pacman &>/dev/null; then
        sudo pacman -S --noconfirm navi
    elif command -v cargo &>/dev/null; then
        cargo install navi
    elif command -v brew &>/dev/null; then
        brew install navi
    else
        echo "    ERROR: Cannot install navi automatically."
        echo "    Install it manually: https://github.com/denisidoro/navi#installation"
        exit 1
    fi
    echo "    navi installed successfully"
fi

# Backup existing cheats if they exist and aren't a git repo
if [ -d "$CHEATS_DIR" ] && [ ! -d "$CHEATS_DIR/.git" ]; then
    BACKUP="${CHEATS_DIR}.backup.$(date +%Y%m%d%H%M%S)"
    echo "    Backing up existing cheats to $BACKUP"
    cp -r "$CHEATS_DIR" "$BACKUP"
fi

# Clone or pull
if [ -d "$CHEATS_DIR/.git" ]; then
    echo "    Updating existing repo..."
    cd "$CHEATS_DIR"
    git pull origin main
else
    echo "    Cloning cheats..."
    mkdir -p "$(dirname "$CHEATS_DIR")"

    if [ -d "$CHEATS_DIR" ] && [ "$(ls -A "$CHEATS_DIR" 2>/dev/null)" ]; then
        # Directory exists with files — init and merge
        cd "$CHEATS_DIR"
        git init
        git remote add origin "$REPO" 2>/dev/null || git remote set-url origin "$REPO"
        git fetch origin
        git checkout -b main 2>/dev/null || true
        git add -A
        git commit -m "Local cheats before merge" --allow-empty 2>/dev/null || true
        git pull origin main --allow-unrelated-histories --no-edit 2>/dev/null || true
    else
        git clone "$REPO" "$CHEATS_DIR"
    fi
fi

echo ""
echo "==> Done! $(find "$CHEATS_DIR" -name '*.cheat' | wc -l) cheatsheets installed."
echo "    Run 'navi' to start using them."
echo ""
echo "    Quick tips:"
echo "      navi                    # Interactive selector"
echo "      navi --query 'scaffold' # Search scaffolds"
echo "      navi --query 'nmap'     # Search security tools"
echo "      navi --query 'docker'   # Search Docker commands"
