#!/bin/bash
# Install python3 (required by c3po MCP server) and set up plugins
# from the michaelansel/claude-code-plugins marketplace

if ! command -v python3 &>/dev/null; then
    echo "Installing python3..."
    apk add --no-cache python3
fi

# Ensure claude is available
if ! command -v claude &>/dev/null; then
    echo "Claude Code not found, skipping plugin setup"
    exit 1
fi

# Workaround for Claude Code tmpdir bug:
# https://github.com/anthropics/claude-code/issues/14799
export TMPDIR=~/.claude/tmp
mkdir -p "$TMPDIR"

# Add michaelansel marketplace if not already present
echo "Updating michaelansel marketplace..."
claude plugin marketplace update michaelansel 2>/dev/null || {
    echo "Adding michaelansel marketplace..."
    claude plugin marketplace add michaelansel/claude-code-plugins
}

# Install or update c3po plugin
if claude plugin list 2>/dev/null | grep -q 'c3po'; then
    echo "c3po plugin already installed, updating..."
    claude plugin update c3po@michaelansel || true
else
    echo "Installing c3po plugin..."
    claude plugin install c3po@michaelansel
fi

# Install or update notify-pushover plugin
if claude plugin list 2>/dev/null | grep -q 'notify-pushover'; then
    echo "notify-pushover plugin already installed, updating..."
    claude plugin update notify-pushover@michaelansel || true
else
    echo "Installing notify-pushover plugin..."
    claude plugin install notify-pushover@michaelansel
fi

echo "Plugin setup complete"
