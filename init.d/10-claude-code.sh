#!/bin/bash
# Install Claude Code CLI and persist state to /data

CLAUDE_DATA="/data/claude"

# Symlink .claude to /data for persistent state
if [[ ! -L "$HOME/.claude" ]]; then
    mkdir -p "$CLAUDE_DATA/state"
    rm -rf "$HOME/.claude"
    ln -s "$CLAUDE_DATA/state" "$HOME/.claude"
    echo "Linked ~/.claude -> $CLAUDE_DATA/state"
fi

# Symlink .claude.json to /data for persistent config
if [[ ! -L "$HOME/.claude.json" ]]; then
    touch "$CLAUDE_DATA/claude.json"
    rm -f "$HOME/.claude.json"
    ln -s "$CLAUDE_DATA/claude.json" "$HOME/.claude.json"
    echo "Linked ~/.claude.json -> $CLAUDE_DATA/claude.json"
fi

if command -v claude &>/dev/null; then
    echo "Claude Code already installed: $(claude --version)"
    exit 0
fi

echo "Installing Claude Code..."
curl -fsSL https://claude.ai/install.sh | sh
