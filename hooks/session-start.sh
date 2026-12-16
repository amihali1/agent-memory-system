#!/usr/bin/env bash
# Claude Code SessionStart hook: surface the memory index so the agent
# knows what it can recall. Prints MEMORY.md (the table of maps) to stdout,
# which the harness injects as context.
# AGENT_MEMORY_INDEX=<file in the vault> prints that file instead, e.g. a short
# index for worker agents. A missing file falls back to MEMORY.md.
set -euo pipefail
VAULT="${AGENT_MEMORY_VAULT:-$HOME/AgentMemory}"
INDEX="$VAULT/${AGENT_MEMORY_INDEX:-MEMORY.md}"
[ -f "$INDEX" ] || INDEX="$VAULT/MEMORY.md"
if [ -f "$INDEX" ]; then
  echo "== Agent memory index ($VAULT) =="
  cat "$INDEX"
else
  echo "[memory] no vault at $VAULT — run scripts/init-vault.sh"
fi
