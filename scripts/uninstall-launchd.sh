#!/usr/bin/env bash
# Unload and remove the seatswitch launchd agent.
set -euo pipefail
TARGET="$HOME/Library/LaunchAgents/com.seatswitch.clean-cooldowns.plist"
if [ -f "$TARGET" ]; then
    launchctl unload "$TARGET" 2>/dev/null || true
    rm "$TARGET"
    echo "removed $TARGET"
else
    echo "nothing to uninstall (not found: $TARGET)"
fi
