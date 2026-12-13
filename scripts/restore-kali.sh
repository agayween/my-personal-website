#!/usr/bin/env bash
set -euo pipefail

REPO="$HOME/Projects/my-personal-website"
SUDO=""

if [ "$EUID" -ne 0 ]; then
    SUDO="sudo"
fi

echo "===== KALI DEVELOPMENT RECOVERY ====="

# Install only missing tools
PACKAGES=()

for item in "git:git" "code-oss:code-oss" \
            "xbindkeys:xbindkeys" "xclip:xclip" \
            "ristretto:ristretto" \
            "xfce4-screenshooter:xfce4-screenshooter"; do
    command_name="${item%%:*}"
    package_name="${item##*:}"

    if ! command -v "$command_name" >/dev/null 2>&1; then
        PACKAGES+=("$package_name")
    fi
done

if [ "${#PACKAGES[@]}" -gt 0 ]; then
    $SUDO apt-get update
    $SUDO apt-get install -y "${PACKAGES[@]}"
else
    echo "Required applications are already installed."
fi

# Restore project and screenshot files
mkdir -p "$HOME/Pictures"

if [ ! -f "$REPO/scripts/snap.sh" ]; then
    echo "ERROR: Screenshot script is missing from the repository."
    exit 1
fi

install -m 755 "$REPO/scripts/snap.sh" "$HOME/snap.sh"

# Restore Git identity
git config --global user.name "agayween"
git config --global user.email "agayween@gmail.com"

# Back up existing mouse shortcut configuration
if [ -f "$HOME/.xbindkeysrc" ]; then
    cp "$HOME/.xbindkeysrc" \
       "$HOME/.xbindkeysrc.backup-$(date +%Y%m%d-%H%M%S)"
fi

# Restore the known working middle-click binding
cat > "$HOME/.xbindkeysrc" <<'CONFIG'
"$HOME/snap.sh"
  b:2
CONFIG

# Restart xbindkeys
pkill -x xbindkeys 2>/dev/null || true
xbindkeys

echo
echo "===== RECOVERY COMPLETE ====="
echo "Screenshot script: $HOME/snap.sh"
echo "Middle-click binding: b:2"
echo "Git identity: $(git config --global user.name)"
echo "Project: $REPO"
