---
name: implement-spec
description: "Implement the result of $to-spec and $to-tickets in code."
---

You have been provided a spec. If it has no implementation tickets, stop and suggest `$to-tickets`.

The issue tracker should have been provided to you. If not, stop and tell the user to run `$setup-matt-pocock-skills`.

The goal is the entire spec implemented on a single **integration branch**, with every ticket resolved the way the issue tracker closes work.

The tickets form a **task graph**. The **frontier** contains every unstarted ticket whose blockers have landed on the integration branch, even if tracker closure is pending.

Delegate all hands-on work, including debugging, to subagents, each started with a fresh context window.

Communication to and from subagents should be sparse. Communicate primarily through **context pointers**: to the spec, tickets, research notes, and previous commits. Don't duplicate information already available via pointers.

Run **implementer subagents** in the background up to available capacity, reserving room for merges. If isolated parallel work is unavailable, ask the user how to proceed before falling back.

Before any external writes, obtain one explicit authorization covering the repository, branches, spec, tickets and planned pushes, PR actions or tracker updates. Reuse authorization already given in the request. Ask again only if the scope changes.

## Steps

1. Require a clean working tree. If `git status --porcelain --untracked-files=all` reports changes, stop and leave them untouched. Ask which base branch to use every run. Record its starting commit for review. Read the spec and tickets to understand the task graph.

2. (optional) Use an **exploration subagent** to conduct any exploration required by the tickets - relevant codebase files or external documentation. Ensure the exploration subagent can save files - it should save its markdown notes in a directory outside the repo, accessible by all future subagents. This lets **implementer subagents** focus on implementation rather than exploration.

3. Create a new integration branch from the recorded commit. If the issue tracker closes work through PRs, or the user asks for one, push the integration branch after the first merge in step 5 and open a draft PR against the selected base, marked as closing the spec and tickets.

4. Use a fresh **implementer subagent** for each ticket, each in its own worktree on its own branch. Each implementer subagent:
   - works from the assigned absolute worktree path and verifies its branch and integration starting commit before editing. If misbased, recreate only a clean, unused worktree created by this run;
   - follows [tdd](../tdd/SKILL.md) to build the ticket, verifies it and commits its work;
   - merges the latest integration tip into its own branch before reporting done. Resolve straightforward conflicts there, recheck the result and pause on ambiguous conflicts or unexpected edits.

   If required tests need ignored resources available only in the main checkout, give that ticket exclusive use of the clean main checkout on its ticket branch. Release that branch from its other worktree first, preserve all work and restore the integration checkout before resuming merges. A skipped required test does not count as passing.

5. Once an **implementer subagent** completes, have a **merger subagent** fast-forward the integration branch. Serialize merges. If the tip advanced, have the implementer integrate it and recheck before retrying.

6. Recompute the **frontier** after each merge and start newly unblocked tickets immediately. If unfinished tickets remain and none can run, report the blockers and pause.

7. Once all tickets have landed, run [code-review](../code-review/SKILL.md) once on the integration branch. Supply the recorded starting commit as the fixed point and the full spec as the requirements. Send all findings to a single fresh **implementer subagent** to fix, verify and commit on top. Integrate the fixes and run the project's final checks. If verification is incomplete, report the blockers and pause before closure.

8. After verification, if a draft PR exists, push the final integration tip, rewrite the PR body (keeping the closing references), comment the code review's reports on it and mark it ready for review. Otherwise, resolve each ticket the way the issue tracker closes work, and report the integration branch. If the tracker doesn't define how to resolve implementation tickets, ask before changing their status.

9. Remove only clean worktrees created by this run whose work has been merged. Preserve and report unfinished worktrees.
