#!/bin/bash
# Ralph Installation Script for Claude Code
# Installs Ralph autonomous coding loop configuration globally

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
RALPH_DIR="$CLAUDE_DIR/ralph"
COMMANDS_DIR="$CLAUDE_DIR/commands"

echo "=========================================="
echo "Ralph for Claude Code - Installation"
echo "=========================================="
echo ""

# Check for Claude Code
if ! command -v claude &> /dev/null; then
    echo "Warning: Claude Code CLI not found in PATH"
    echo "Install from: https://docs.anthropic.com/en/docs/claude-code"
    echo ""
fi

# Create directories
echo "Creating directories..."
mkdir -p "$RALPH_DIR"
mkdir -p "$COMMANDS_DIR"

# Copy scripts
echo "Installing scripts..."
cp "$SCRIPT_DIR/scripts/ralph-once.sh" "$RALPH_DIR/"
cp "$SCRIPT_DIR/scripts/afk-ralph.sh" "$RALPH_DIR/"
chmod +x "$RALPH_DIR/ralph-once.sh"
chmod +x "$RALPH_DIR/afk-ralph.sh"

# Copy templates
echo "Installing templates..."
cp "$SCRIPT_DIR/templates/prompt.md" "$RALPH_DIR/"
cp "$SCRIPT_DIR/templates/prd.json.example" "$RALPH_DIR/"
cp "$SCRIPT_DIR/templates/prd.md.example" "$RALPH_DIR/"

# Copy commands (slash commands for Claude Code)
echo "Installing commands..."
cp "$SCRIPT_DIR/commands/prd.md" "$COMMANDS_DIR/"
cp "$SCRIPT_DIR/commands/ralph.md" "$COMMANDS_DIR/"

# Install global CLAUDE.md (backup existing if present)
if [[ -f "$CLAUDE_DIR/CLAUDE.md" ]]; then
    echo "Backing up existing CLAUDE.md..."
    cp "$CLAUDE_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md.backup.$(date +%Y%m%d%H%M%S)"
fi
cp "$SCRIPT_DIR/templates/CLAUDE.md" "$CLAUDE_DIR/"

# Copy README
cp "$SCRIPT_DIR/README.md" "$RALPH_DIR/"

echo ""
echo "=========================================="
echo "Installation complete!"
echo "=========================================="
echo ""
echo "Files installed:"
echo "  $RALPH_DIR/ralph-once.sh    (HITL script)"
echo "  $RALPH_DIR/afk-ralph.sh     (AFK script)"
echo "  $RALPH_DIR/prompt.md        (Agent instructions)"
echo "  $COMMANDS_DIR/prd.md        (/prd command)"
echo "  $COMMANDS_DIR/ralph.md      (/ralph command)"
echo "  $CLAUDE_DIR/CLAUDE.md       (Global guidelines)"
echo ""
echo "Quick start:"
echo "  1. cd into your project"
echo "  2. Run: claude"
echo "  3. Type: /prd (to create a PRD)"
echo "  4. Type: /ralph (to convert to JSON)"
echo "  5. Run: ~/.claude/ralph/ralph-once.sh"
echo ""
echo "Optional - add to PATH:"
echo "  echo 'export PATH=\"\$HOME/.claude/ralph:\$PATH\"' >> ~/.zshrc"
echo "  source ~/.zshrc"
echo ""
