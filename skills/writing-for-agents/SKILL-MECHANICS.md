# Skill mechanics

The skill-specific branch of [`writing-for-agents`](SKILL.md): what changes when the document is a skill (frontmatter, the invocation choice, and router skills). Everything else about writing it is the universal reference in `SKILL.md`.

## Invocation

Codex requires `name` and `description` in the frontmatter of both kinds of skill.

- A **model-invoked** skill allows implicit invocation by default. Write a model-facing description carrying the trigger branches (the pointer-writing rules in `SKILL.md` apply in full). The description is the skill's top-level context pointer. You pay context load for discoverability. You can still type `$skill-name`. A model-invoked skill whose content is all reference is also one home for shared reference, so material needed by several skills lives in one place.
- A **user-invoked** skill requires explicit invocation with `$skill-name`. You pay cognitive load because you have to remember it exists. Keep a one-line description for the user and set this in the skill's `agents/openai.yaml`:

  ```yaml
  policy:
    allow_implicit_invocation: false
  ```

Pick model-invocation only when the agent must reach the skill on its own, or another skill must. If it only ever fires by hand, make it user-invoked.

When two user-invoked skills need the same reference, put it in a plain file both can point at.

## Splitting by invocation

The invocation cut of splitting (the sequence cut lives in `SKILL.md`): split off a model-invoked skill when you have a distinct leading word that should trigger it on its own (a trigger word you actually use in your prompts), or another skill must reach it. You pay context load for the new always-loaded description, so that independent reach has to be worth it.

## Router skills

When user-invoked skills multiply past what you can remember, that piled-up cognitive load is cured by a **router skill**: one user-invoked skill that names the others and when to reach for each, so the human has one skill to remember instead of many. Have the router suggest the appropriate `$skill-name` for the user to invoke explicitly.
