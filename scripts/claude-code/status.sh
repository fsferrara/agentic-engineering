#!/usr/bin/env sh
set -eu
REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export REPO_ROOT
. "$REPO_ROOT/scripts/lib/symlink.sh"

CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"

status_tree "$REPO_ROOT/agents"   "$CLAUDE_HOME/agents"
status_tree "$REPO_ROOT/skills"   "$CLAUDE_HOME/skills"
status_tree "$REPO_ROOT/commands" "$CLAUDE_HOME/commands"
