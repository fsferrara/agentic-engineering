#!/bin/sh

# This skill path
SKILL_DIR=$(dirname $(realpath $0))
# Link the worktree-cleanup script into the user's PATH
ln -sf "${SKILL_DIR}/scripts/worktree-cleanup" ${HOME}/.local/bin/worktree-cleanup
