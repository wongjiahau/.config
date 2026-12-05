#!/bin/sh
# Links Claude Code's global instructions and skills to this repo. Safe to re-run.
set -e
repo="$HOME/.config/claude"

link() {
  src="$1"; dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "Already linked: $dst -> $src"; return 0
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backed up existing $dst"
  fi
  ln -s "$src" "$dst"
  echo "Linked: $dst -> $src"
}

link "$repo/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
for skill in "$repo"/skills/*/; do
  [ -d "$skill" ] || continue
  name=$(basename "$skill")
  link "${skill%/}" "$HOME/.claude/skills/$name"
done
