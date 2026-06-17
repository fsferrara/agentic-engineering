#!/usr/bin/env sh
set -eu
REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export REPO_ROOT
. "$REPO_ROOT/scripts/lib/symlink.sh"

BIN_HOME="${BIN_HOME:-$HOME/bin}"

link_file "$REPO_ROOT/skills/worktree-setup/scripts/worktree-setup"     "$BIN_HOME"
link_file "$REPO_ROOT/skills/worktree-cleanup/scripts/worktree-cleanup" "$BIN_HOME"
report_skips
