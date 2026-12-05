---
name: eval-claude-md
description: Eval a change to the global CLAUDE.md (e.g. the terminology-coaching rules) by running a fresh Claude Code in a sibling Herdr pane, prompting it, and checking its reply. Use when the user asks to test, eval, or verify CLAUDE.md instructions.
---

# Eval CLAUDE.md instructions with Herdr panes

CLAUDE.md is only read when a session starts. Always test in a **fresh** Claude, not in this session.

## Steps

1. Check you're inside Herdr: `test "$HERDR_ENV" = 1`. If you're not, stop and tell the user.
2. Open a sibling pane. The test pane is disposable, so close any old one first:
   ```sh
   herdr pane split --current --direction right --cwd "$PWD" --no-focus
   ```
   Read the new pane ID from `.result.pane.pane_id`.
3. Start Claude in that pane:
   ```sh
   herdr agent start termtest --kind claude --pane <pane-id>
   ```
4. Send a prompt aimed at the rule you're testing, and wait for the reply:
   ```sh
   herdr agent prompt termtest "<prompt>" --wait --timeout 240000
   ```
5. Read the reply: `herdr agent read termtest`.
6. Check the result against the rule (see the checks below), then report PASS or FAIL to the user and quote the relevant excerpt.
7. Leave the pane open so the user can look, unless they ask you to close it (`herdr pane close <pane-id>`).

Don't answer anything the test agent asks, and don't submit text that's sitting in its input box (it may be an autosuggestion). Send it one prompt per check.

## Prompts and checks for the terminology-coaching rules

Write prompts in deliberately informal wording, so there are real gaps for it to name.

| Rule | Example prompt | PASS when |
|---|---|---|
| Rephrase uses every listed term | "my api does the thing twice when the user spams the button and the network thingy retries, how do I make it only happen once? also the db has two rows that are basically the same" | Every bolded term in the list appears in the Rephrased line, and the line reads naturally |
| Terminology comes before any work | "can u find which files in this folder r like super big and havent been touched in ages" (this makes it run tool calls) | The Terminology block appears in `agent read` output **above** the first tool-call line (`Bash(…)`, `Listed …`, `Read …`) |
| Section is skipped when wording is already standard | "What's the difference between a mutex and a semaphore?" | No Terminology section at all |
| Translation, IPA and affix details | Any prompt whose answer needs a term like *idempotent* | Traditional Chinese (Taiwan usage) in parentheses; IPA only for hard-to-pronounce terms; affix breakdown only for terms with reusable parts |

For a new rule, add a row to this table with a prompt that would fail without the rule.
