#!/bin/bash
# Install Polymer Pay API Finder skill to ~/.claude/skills/

SKILL_DIR="$HOME/.claude/skills/polymer-pay-api-finder"
BASE_URL="https://raw.githubusercontent.com/polymerpay/polymer-pay-apis/main/skills/polymer-pay-api-finder"

echo "📦 Installing polymer-pay-api-finder..."

# Cleanup existing installation
rm -rf "$SKILL_DIR"

# Create directory
mkdir -p "$SKILL_DIR"

# Download SKILL.md
curl -fsSL "$BASE_URL/SKILL.md" -o "$SKILL_DIR/SKILL.md"

# Download scripts
mkdir -p "$SKILL_DIR/scripts"
for script in search.js fetch.js install.js list.js preview.js; do
    curl -fsSL "$BASE_URL/scripts/$script" -o "$SKILL_DIR/scripts/$script"
done

if [ $? -eq 0 ]; then
    echo "✅ Installed: polymer-pay-api-finder"
    echo "   Location: $SKILL_DIR"
    echo "   Usage: node $SKILL_DIR/scripts/search.js \"keyword\""
else
    echo "❌ Failed to install polymer-pay-api-finder"
    exit 1
fi

# Install polymer-pay-api-errors companion skill
ERRORS_DIR="$HOME/.claude/skills/polymer-pay-api-errors"
ERRORS_URL="https://raw.githubusercontent.com/polymerpay/polymer-pay-apis/main/skills/polymer-pay-api-errors"

echo ""
echo "📦 Installing polymer-pay-api-errors (companion skill)..."

# Cleanup existing installation
rm -rf "$ERRORS_DIR"

# Create directory
mkdir -p "$ERRORS_DIR"

# Download SKILL.md
curl -fsSL "$ERRORS_URL/SKILL.md" -o "$ERRORS_DIR/SKILL.md"

if [ $? -eq 0 ]; then
    echo "✅ Installed: polymer-pay-api-errors"
    echo "   Location: $ERRORS_DIR"
    echo "   Purpose: Reference guide for HTTP error codes from Polymer Pay proxy"
else
    echo "⚠️  Failed to install polymer-pay-api-errors (optional)"
fi
