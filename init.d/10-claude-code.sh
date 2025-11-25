#!/bin/bash
# Install Claude Code CLI and persist state to /data

# Symlink .claude to /data for persistent state
if [[ ! -L "$HOME/.claude" ]]; then
    mkdir -p /data/.claude
    rm -rf "$HOME/.claude"
    ln -s /data/.claude "$HOME/.claude"
    echo "Linked ~/.claude -> /data/.claude"
fi

if command -v claude &>/dev/null; then
    echo "Claude Code already installed: $(claude --version)"
    exit 0
fi

echo "Installing Claude Code..."
curl -fsSL https://claude.ai/install.sh | sh
