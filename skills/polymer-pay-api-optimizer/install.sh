#!/bin/bash
# Install Polymer Pay API Optimizer skill to ~/.claude/skills/

SKILL_DIR="$HOME/.claude/skills/polymer-pay-api-optimizer"
BASE_URL="https://raw.githubusercontent.com/polymerpay/polymer-pay-apis/main/skills/polymer-pay-api-optimizer"

echo "Installing polymer-pay-api-optimizer..."

# Cleanup existing installation
rm -rf "$SKILL_DIR"

# Create directories
mkdir -p "$SKILL_DIR/scripts"
mkdir -p "$SKILL_DIR/data"

# Track failures
FAILED=0

# Download SKILL.md
curl -fsSL "$BASE_URL/SKILL.md" -o "$SKILL_DIR/SKILL.md" || FAILED=1

# Download scripts
for script in optimize.js compare.js audit.js; do
    curl -fsSL "$BASE_URL/scripts/$script" -o "$SKILL_DIR/scripts/$script" || FAILED=1
done

# Download pricing data
curl -fsSL "$BASE_URL/data/pricing.json" -o "$SKILL_DIR/data/pricing.json" || FAILED=1

if [ $FAILED -eq 0 ]; then
    echo "Installed: polymer-pay-api-optimizer"
    echo "   Location: $SKILL_DIR"
    echo "   Usage: node $SKILL_DIR/scripts/optimize.js \"email verification\""
else
    echo "Failed to install polymer-pay-api-optimizer"
    rm -rf "$SKILL_DIR"
    exit 1
fi
