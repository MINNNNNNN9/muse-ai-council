#!/bin/sh
# Install the ai_council skill into your Muse custom skills folder.
set -eu
SRC="$(cd "$(dirname "$0")" && pwd)/skill/ai_council"
DEST="${MUSE_SKILLS_DIR:-$HOME/workspace/custom-skills}/ai_council"
mkdir -p "$(dirname "$DEST")"
cp -r "$SRC" "$DEST"
echo "Installed ai_council to $DEST"
echo "Try asking your Muse: Convene the council on a decision that matters."
echo "Modes: quick / standard / deep / premortem / redteam / tiebreak"
