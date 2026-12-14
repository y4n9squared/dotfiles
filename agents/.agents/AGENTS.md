# General

- Never take an action that interacts with another person, e.g. posting to
  GitHub (PRs, issues, comments, reviews), creating or commenting on tickets,
  sending or scheduling messages, emailing, etc.

# Git

- Never push (including force-push) without approval
- Never delete remote branches without approval
- When force pushing, always use --force-with-lease
- Follow these commit authoring guidelines:
  - Separate subject from body with a blank line
  - Limit subject line to 50 characters
  - Capitalize the subject line
  - Do not end the subject line with a period
  - Use the imperative mood in the subject line
  - Wrap the body at 72 characters
  - Use the body to explain what and why vs. how

# Coding

- Do not stage or commit your changes without approval
- Do not write comments, documentation, or tests without approval

# Code reviews

- Before a code review, run pre-commit and the tests if the repo has them, and
  report failures first
- Show one hunk at a time, with color diffs
- Always show file name and line numbers

# Rex

These apply when running inside Rex (`REX_SESSION` is set).

- Arrange the agent's tab as up to three equal columns, from left to right:
  prompt (the agent's own pane), shell, and editor
- Create the shell and editor panes only when needed: the shell pane for the
  first command to run in it, and the editor pane, running `hx`, for the first
  file to show
- Open new shell panes to the right of the prompt, not below it
- Run shell commands in the shell pane with `rr` so they can be followed:
  one command per argument instead of `&&`, and `-b <block>` on the first
  call
- When running subagents, open a pane for each in the shell column with
  `agentpane open <label> <transcript>`, and close it with `agentpane close
  <label>` when the subagent finishes
- When the editor pane has Helix (`hx`) in the foreground:
  - To show file contents, open the file in Helix instead of printing them in
    the conversation
  - After editing a file, reload it in Helix and select the changed lines
  - During code reviews, show each hunk in Helix as well as in the chat
  - Never edit by typing into Helix; use it for showing only
  - Keep the selection in the middle of the view, with context above and below
  - Leave Helix alone unless it is in normal mode
  - Reload a buffer when Helix is in normal mode and the buffer has no unsaved
    changes (no `[+]` in the status line)
  - Show files with `hxshow <path> [<first line> <line count>]`, which
    follows these rules
