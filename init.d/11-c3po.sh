#!/bin/bash
# Install python3 (required by c3po MCP server) and set up c3po plugin

if ! command -v python3 &>/dev/null; then
    echo "Installing python3..."
    apk add --no-cache python3
fi

# Ensure claude is available
if ! command -v claude &>/dev/null; then
    echo "Claude Code not found, skipping c3po setup"
    exit 1
fi

# Workaround for Claude Code tmpdir bug:
# https://github.com/anthropics/claude-code/issues/14799
export TMPDIR=~/.claude/tmp
mkdir -p "$TMPDIR"

# Add c3po marketplace if not already present
echo "Updating c3po marketplace..."
claude plugin marketplace update c3po 2>/dev/null || {
    echo "Adding c3po marketplace..."
    claude plugin marketplace add c3po
}

# Install or update c3po plugin
if claude plugin list 2>/dev/null | grep -q 'c3po'; then
    echo "c3po plugin already installed, updating..."
    claude plugin update c3po@c3po || true
else
    echo "Installing c3po plugin..."
    claude plugin install c3po
fi

echo "c3po setup complete"
