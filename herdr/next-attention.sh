#!/bin/sh
# Focus the next agent needing attention (blocked, or done-but-unseen),
# cycling in agent-list order starting after the focused agent.
PATH="$HOME/.local/bin:$HOME/.local/share/mise/shims:/opt/homebrew/bin:$PATH"
target=$(herdr agent list | jq -r '
  .result.agents as $a
  | ([$a | to_entries[] | select(.value.focused) | .key] | first // -1) as $cur
  | [$a | to_entries[] | select(.value.agent_status == "blocked" or .value.agent_status == "done")] as $hits
  | (([$hits[] | select(.key > $cur)] + $hits) | first | .value.pane_id) // empty')
[ -n "$target" ] && herdr agent focus "$target"
