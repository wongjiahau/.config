## Pre-installation

Before installing these configs, you will need to make sure that the `~/.config`
directory does not exists.

To backup your existing config, consider renaming the folder. For example,

```fish
mv ~/.config ~/.config_backup
```

## Installation

```fish
git clone https://github.com/wongjiahau/.config ~/.config
```

### Dependencies

Rust:

```fish
# Needed by Neovim Spectre
cargo install ripgrep
```

Go:

```fish
# Needed for SQL Language server
git clone https://github.com/lighttiger2505/sqls.git
cd sqls
go build
mv sqls /usr/local/bin
```

## Claude Code

`claude/CLAUDE.md` holds my global instructions for Claude Code (all projects).
Claude Code reads them from `~/.claude/CLAUDE.md`, which should be a symlink to
this file, so edits here take effect and stay version-controlled.

**To restore on a new machine** (Claude: follow these steps if asked to set this up):

1. Clone this repo to `~/.config` (see Installation above).
2. Run `~/.config/claude/install.sh`. It creates the symlink, backs up any
   existing `~/.claude/CLAUDE.md`, and is safe to re-run.
3. Verify: `readlink ~/.claude/CLAUDE.md` prints `~/.config/claude/CLAUDE.md`.
4. Start a new Claude session; instructions load at session start.

Only `CLAUDE.md` belongs here. Never commit the rest of `~/.claude/` (it holds
credentials, session history, and `settings.local.json`).

For claude.ai and the Claude desktop chat, paste the contents of
`claude/CLAUDE.md` into Settings → Profile → personal preferences manually.
