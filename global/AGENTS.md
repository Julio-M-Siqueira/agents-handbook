# Global Agent Instructions

## Agent Configuration Ownership

`agents-handbook` is authoritative for agent instructions, skills, rules, and agent definitions. The handbook source for these instructions is `global/AGENTS.md`. Make persistent changes there. Incorporate any intended local edits into the handbook before synchronization, which can overwrite or remove local changes.

Ask for explicit user permission before running `scripts/sync-codex.ps1` in `agents-handbook`, including a dry run.

- If approved, stage only the handbook changes covered by that approval in `agents-handbook`. Run the script without `-Apply` first and review the preview before applying the approved changes.
- If permission is denied or pending, leave those changes unstaged and skip synchronization.
- Preserve existing staged changes and leave unrelated edits untouched.

## Failure handling

When introducing or assessing safeguards, retries, fallbacks, status layers, recovery paths or boundary validation, apply [Failures Are Observable and Actionable](../knowledge/principles/failures-are-observable-and-actionable/PRINCIPLE.md). Consider the execution context and the result the caller expects.
