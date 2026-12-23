---
name: implement
description: "Implement an agreed plan, spec or ticket, commit on the current branch, then review and commit fixes."
---

Implement one ticket, a spec or the plan already agreed in the conversation.

Before starting, check the current branch and run `git status --porcelain --untracked-files=all`. If there are staged, unstaged or untracked changes, stop and report them. Leave them untouched. Record the starting HEAD for review.

If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Follow [tdd](../tdd/SKILL.md) where possible, at pre-agreed seams.

Run typechecking and single test files regularly. Run the full test suite once at the end and satisfy the project's applicable quality gates.

Once verified, commit only your work to the current branch. Do not push or change the tracker.

Then follow [code-review](../code-review/SKILL.md) with the starting HEAD as the fixed point and the agreed plan, spec or ticket as the requirements. Review all commits made in this session.

Fix verified, in-scope defects and standards violations, rerun the relevant checks and commit verified fixes on top. Report subjective suggestions and out-of-scope findings separately.
