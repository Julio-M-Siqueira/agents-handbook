# Agents Handbook Instructions

This repository is the source of truth for reusable agent workflows and project-specific guidance.

## Synchronization

Edit the handbook source for agent instructions, skills, rules, and agent definitions. Do not manually edit managed targets in `~/.codex` or registered project roots.

Ask for explicit user permission before running `scripts/sync-codex.ps1` in `agents-handbook`, including a dry run.

- If approved, stage only the handbook changes covered by that approval in `agents-handbook`. Run the script without `-Apply` first and review the preview before applying the approved changes.
- If permission is denied or pending, leave those changes unstaged and skip synchronization.
- Preserve existing staged changes and leave unrelated edits untouched.
