#!/usr/bin/env bash
# Render the launchd plist template with this repo's absolute bin/ path,
# install it to ~/Library/LaunchAgents/, and load it.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BIN_DIR="$REPO/bin"
TEMPLATE="$REPO/launchd/com.seatswitch.clean-cooldowns.plist.template"
LABEL="com.seatswitch.clean-cooldowns"
TARGET="$HOME/Library/LaunchAgents/${LABEL}.plist"

if [ ! -f "$TEMPLATE" ]; then
    echo "error: template not found at $TEMPLATE" >&2
    exit 1
fi

mkdir -p "$HOME/Library/LaunchAgents"

# Render the template (substitute __SEATSWITCH_BIN__ with absolute bin/ path)
sed "s|__SEATSWITCH_BIN__|${BIN_DIR}|g" "$TEMPLATE" > "$TARGET"
echo "installed $TARGET"

# Reload (unload first in case it was already loaded)
launchctl unload "$TARGET" 2>/dev/null || true
launchctl load "$TARGET"
echo "loaded launchd agent: $LABEL"
echo "logs: /tmp/seatswitch.log"
