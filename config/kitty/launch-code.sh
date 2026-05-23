#!/usr/bin/env bash
# Attach to existing "code" session, or create it if it doesn't exist
# This means your editor, splits, and running processes survive window closes
exec tmux new-session -A -s code

