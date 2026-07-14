#!/bin/sh

# This skill path
SKILL_DIR=$(dirname $(realpath $0))
# Link the worktree-setup script into the user's PATH
ln -sf "${SKILL_DIR}/scripts/worktree-setup" ${HOME}/.local/bin/worktree-setup
