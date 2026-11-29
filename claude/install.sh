#!/bin/sh
# Links Claude Code's global instructions to this repo. Safe to re-run.
set -e
src="$HOME/.config/claude/CLAUDE.md"
dst="$HOME/.claude/CLAUDE.md"
mkdir -p "$HOME/.claude"
if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
  echo "Already linked: $dst -> $src"; exit 0
fi
if [ -e "$dst" ] || [ -L "$dst" ]; then
  mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
  echo "Backed up existing $dst"
fi
ln -s "$src" "$dst"
echo "Linked: $dst -> $src"
