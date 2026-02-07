#!/bin/bash
# Container initialization orchestrator
# Runs all scripts in init.d/ on first login after container reset

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MARKER="/root/.initialized"
INIT_DIR="$SCRIPT_DIR/init.d"

# Ensure scripts can find tools installed to ~/.local/bin (e.g. claude)
export PATH="$HOME/.local/bin:$PATH"

# Exit if already initialized
if [[ -f "$MARKER" ]]; then
    return 0 2>/dev/null || exit 0
fi

echo -e "\n\033[1;34m════════════════════════════════════════\033[0m"
echo -e "\033[1;34m  Container Initialization Starting\033[0m"
echo -e "\033[1;34m════════════════════════════════════════\033[0m\n"

# Run each script in init.d
for script in "$INIT_DIR"/*.sh; do
    [[ -e "$script" ]] || continue
    [[ -x "$script" ]] || continue
    name=$(basename "$script")
    echo -e "\033[1;33m▶ Running: $name\033[0m"
    echo "────────────────────────────────────────"
    if ! bash "$script"; then
        echo -e "\033[1;31m✗ FAILED: $name\033[0m"
        echo -e "\033[1;31mInitialization aborted. Will retry on next login.\033[0m"
        return 1 2>/dev/null || exit 1
    fi
    echo -e "\033[1;32m✓ Completed: $name\033[0m\n"
done

# Mark as initialized
touch "$MARKER"
echo -e "\033[1;34m════════════════════════════════════════\033[0m"
echo -e "\033[1;32m  Container Initialization Complete!\033[0m"
echo -e "\033[1;34m════════════════════════════════════════\033[0m\n"
