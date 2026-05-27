#!/bin/bash
# ============================================================
# TestPilot UI — Update Script
# Pull latest agent files and optionally re-setup a project
# ============================================================

set -euo pipefail

GREEN='[0;32m'
YELLOW='[1;33m'
NC='[0m'

CENTRAL="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "🔄 TestPilot UI — Update"
echo "========================="

if [ -d "$CENTRAL/.git" ]; then
    echo "Pulling latest agent code..."
    cd "$CENTRAL"
    git pull origin main --quiet 2>/dev/null || git pull --quiet 2>/dev/null || echo -e "${YELLOW}⚠ Unable to pull from remote — using local files${NC}"
    echo -e "${GREEN}✅ Central hub updated${NC}"
else
    echo -e "${YELLOW}ℹ Not a git repo — using local files as-is${NC}"
fi

if [ $# -ge 1 ]; then
    echo ""
    echo "Re-running setup for: $1"
    "$CENTRAL/setup.sh" "$1"
else
    echo ""
    echo "Usage: ./update.sh /path/to/frontend-project"
    echo "  - pulls latest TestPilot UI files"
    echo "  - re-copies prompts, knowledge packs, and setup files"
    echo "  - syncs the latest LEARNINGS.md"
fi

echo ""
echo -e "${GREEN}✅ Done${NC}"
