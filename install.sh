#!/usr/bin/env bash
# install.sh — Solana Funding Copilot installer
# Copies the skill into .claude/skills/ in the current project directory.

set -euo pipefail

SKILL_NAME="solana-funding-copilot"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-.claude/skills/$SKILL_NAME}"

echo "Installing $SKILL_NAME..."

# Create target directory structure
mkdir -p "$TARGET_DIR"/{skill,agents,commands,rules,frameworks}

# Copy all skill files
cp -r "$SCRIPT_DIR/skill/"* "$TARGET_DIR/skill/"
cp -r "$SCRIPT_DIR/agents/"* "$TARGET_DIR/agents/"
cp -r "$SCRIPT_DIR/commands/"* "$TARGET_DIR/commands/"
cp -r "$SCRIPT_DIR/rules/"* "$TARGET_DIR/rules/"
cp -r "$SCRIPT_DIR/frameworks/"* "$TARGET_DIR/frameworks/"
cp "$SCRIPT_DIR/README.md" "$TARGET_DIR/"

echo ""
echo "Installed to: $TARGET_DIR"
echo ""
echo "Usage in Claude Code:"
echo "  /startup-assessment    <- Start here"
echo "  /find-grants           <- Grant matches"
echo "  /accelerator-match     <- Accelerator matches"
echo "  /funding-roadmap       <- 90-day action plan"
echo ""
echo "Or ask naturally: 'Am I ready for funding?'"
