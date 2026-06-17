#!/usr/bin/env sh
set -eu
REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export REPO_ROOT
. "$REPO_ROOT/scripts/lib/symlink.sh"

BIN_HOME="${BIN_HOME:-$HOME/bin}"

[ -d "$BIN_HOME" ] || exit 0

unlink_file "$REPO_ROOT/skills/worktree-setup/scripts/worktree-setup"     "$BIN_HOME"
unlink_file "$REPO_ROOT/skills/worktree-cleanup/scripts/worktree-cleanup" "$BIN_HOME"
