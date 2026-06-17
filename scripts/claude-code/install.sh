#!/usr/bin/env sh
set -eu
REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export REPO_ROOT
. "$REPO_ROOT/scripts/lib/symlink.sh"

CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"

link_tree "$REPO_ROOT/agents"   "$CLAUDE_HOME/agents"
link_tree "$REPO_ROOT/skills"   "$CLAUDE_HOME/skills"
link_tree "$REPO_ROOT/commands" "$CLAUDE_HOME/commands"
report_skips
