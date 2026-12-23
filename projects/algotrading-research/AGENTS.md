# algotrading-research

## Agent Configuration Ownership

The authoritative handbook root for agent instructions, skills, rules, and agent definitions is `D:/Codigos/agents-handbook`.

When asked to change this project's `AGENTS.md`, edit `D:/Codigos/agents-handbook/projects/algotrading-research/AGENTS.md`. For other agent configuration changes, edit the corresponding handbook source. If you lack access, request it from the user. Leave deployed copies in the project and `~/.codex` untouched.

Ask for explicit user permission before running `scripts/sync-codex.ps1` in `agents-handbook`, including a dry run.

- If approved, stage only the handbook changes covered by that approval in `agents-handbook`. Run the script without `-Apply` first and review the preview before applying the approved changes.
- If permission is denied or pending, leave those changes unstaged and skip synchronization.
- Preserve existing staged changes and leave unrelated edits untouched.
