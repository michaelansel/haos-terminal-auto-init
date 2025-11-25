# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a container initialization framework for Home Assistant OS. It runs setup scripts automatically on first login after a container reset.

## Architecture

- `init.sh` - Main orchestrator, sourced from `.bash_profile`
- `init.d/*.sh` - Numbered scripts that run in sorted order
- Marker file `/root/.initialized` prevents re-running after success

## Script Numbering Convention

- `00-09` - Early setup (networking, prerequisites)
- `10-19` - Core tools installation
- `20-29` - Additional tools
- `30+` - Configuration and customization
- `99` - Cleanup/despecialization (runs last)

## Adding Scripts

Create executable scripts in `init.d/` with numeric prefix:

```bash
chmod +x init.d/20-my-script.sh
```

Scripts should be idempotent (check if work is already done before proceeding).

## Testing

Force re-initialization:
```bash
rm /root/.initialized
```

Then start a new login session.

## Key Paths

- Claude Code state persisted to `/data/claude/`
- `~/.claude` symlinks to `/data/claude/state`
- `~/.claude.json` symlinks to `/data/claude/claude.json`
