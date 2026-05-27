#!/bin/bash
# ============================================================
# TestPilot UI — Setup Script
# Run this once to copy the agent into a frontend project
# ============================================================

set -euo pipefail

GREEN='[0;32m'
YELLOW='[1;33m'
RED='[0;31m'
NC='[0m'

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CENTRAL_PATH="$SCRIPT_DIR"

echo ""
echo "🧪 TestPilot UI — Project Setup"
echo "================================"
echo ""
echo -e "Central agent location: ${GREEN}${CENTRAL_PATH}${NC}"
echo ""

if [ $# -ge 1 ]; then
    PROJECT_PATH="$1"
else
    echo "Enter the full path to your frontend project:"
    read -r PROJECT_PATH
fi

PROJECT_PATH="${PROJECT_PATH/#\~/$HOME}"

if [ ! -d "$PROJECT_PATH" ]; then
    echo -e "${RED}Error: Directory '$PROJECT_PATH' does not exist${NC}"
    exit 1
fi

mkdir -p "$PROJECT_PATH/.github/prompts"
mkdir -p "$PROJECT_PATH/.github/ISSUE_TEMPLATE"
mkdir -p "$PROJECT_PATH/knowledge-packs"

cp "$CENTRAL_PATH/.github/copilot-instructions.md" "$PROJECT_PATH/.github/"
cp "$CENTRAL_PATH/.github/copilot-setup-steps.yml" "$PROJECT_PATH/.github/"
cp "$CENTRAL_PATH/.github/agent-config.yml" "$PROJECT_PATH/.github/"
cp "$CENTRAL_PATH/.github/prompts/"*.md "$PROJECT_PATH/.github/prompts/"
cp "$CENTRAL_PATH/.github/ISSUE_TEMPLATE/"*.yml "$PROJECT_PATH/.github/ISSUE_TEMPLATE/"
cp "$CENTRAL_PATH/knowledge-packs/"*.md "$PROJECT_PATH/knowledge-packs/"
cp "$CENTRAL_PATH/LEARNINGS.md" "$PROJECT_PATH/" 2>/dev/null || true

python3 <<PY
from pathlib import Path
config = Path(r"$PROJECT_PATH/.github/agent-config.yml")
text = config.read_text(encoding="utf-8")
text = text.replace('central_agent_path: ""', f'central_agent_path: "{Path(r"$CENTRAL_PATH")}"')
config.write_text(text, encoding="utf-8")
PY

echo -e "${GREEN}✅ Agent files copied${NC}"
echo -e "${GREEN}✅ Knowledge packs copied${NC}"
echo -e "${GREEN}✅ Central path configured${NC}"
echo -e "${GREEN}✅ LEARNINGS.md synced${NC}"
echo ""
echo "Next steps:"
echo "  1. Open your project in VS Code or IntelliJ"
echo "  2. Open Copilot Chat"
echo "  3. Run: @workspace /full-workflow"
echo ""
