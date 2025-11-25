# auto-init

Container initialization framework that runs setup scripts on first login after container reset.

## How it works

1. `.bash_profile` sources `init.sh` on login
2. If `/root/.initialized` exists, skip (already initialized)
3. Otherwise, run all `*.sh` scripts in `init.d/` in sorted order
4. On success, create marker file
5. On failure, abort and retry on next login

## Structure

```
/data/auto-init/
├── init.sh      # Main orchestrator
├── init.d/      # Initialization scripts
│   ├── 00-foothold.sh
│   └── 10-claude-code.sh
└── README.md
```

## Adding new scripts

Create a numbered shell script in `init.d/`:

```bash
#!/bin/bash
# Description

# Check if already done (idempotent)
if command -v my-tool &>/dev/null; then
    echo "my-tool already installed"
    exit 0
fi

# Do setup
```

Make it executable:

```bash
chmod +x /data/auto-init/init.d/20-my-script.sh
```

## Numbering convention

- `00-09` - Early setup (networking, prerequisites)
- `10-19` - Core tools installation
- `20-29` - Additional tools
- `30+`   - Configuration and customization

Lower numbers run first.

## Setup

Add this line to `/data/.bash_profile` (which is symlinked to `/root/.bash_profile`):

```bash
# Container initialization (runs once after reset)
[[ -f /data/auto-init/init.sh ]] && source /data/auto-init/init.sh
```

## Manual re-initialization

To force re-initialization on next login:

```bash
rm /root/.initialized
```
