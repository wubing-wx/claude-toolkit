#!/usr/bin/env bash
# One-command install for Claude Code Toolkit
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Claude Code Toolkit..."

# Hooks
mkdir -p ~/.claude/hooks
cp "$SCRIPT_DIR/hooks/guard.sh" ~/.claude/hooks/guard.sh
chmod +x ~/.claude/hooks/guard.sh
echo "  [ok] Safety hook: ~/.claude/hooks/guard.sh"

# Skills
mkdir -p ~/.claude/skills
cp "$SCRIPT_DIR/skills/generate-changelog.md" ~/.claude/skills/
cp "$SCRIPT_DIR/skills/changelog.sh" ~/.claude/skills/
chmod +x ~/.claude/skills/changelog.sh
echo "  [ok] Skill: generate-changelog"

# Tools
cp "$SCRIPT_DIR/tools/claude-review.sh" /usr/local/bin/claude-review 2>/dev/null || {
    mkdir -p ~/bin
    cp "$SCRIPT_DIR/tools/claude-review.sh" ~/bin/claude-review
    chmod +x ~/bin/claude-review
    echo "  [ok] Tool: ~/bin/claude-review"
}
chmod +x /usr/local/bin/claude-review 2>/dev/null && echo "  [ok] Tool: /usr/local/bin/claude-review" || true

echo ""
echo "Done! Templates are in templates/ — copy to your project as needed."
echo "Run 'claude-review --help' to test the PR reviewer."
