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
