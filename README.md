# Agents Handbook

Reusable instructions, skills and software architecture principles for coding agents.

## Repository layout

| Directory | Contents |
|---|---|
| [global](global/AGENTS.md) | Shared agent instructions |
| [skills](skills/) | Reusable skill packages |
| [knowledge](knowledge/principles/) | Architectural principles, examples and reading notes |

## Skills

[Grilling](skills/grilling/SKILL.md) stress-tests a plan in read-only rounds. [Show Me](skills/show-me/SKILL.md) shows the complete decision tree before each round. The frontier includes every unanswered question whose prerequisites are settled.

Explicitly invoke [Grill with Docs](skills/grill-with-docs/SKILL.md) to combine that interview with [Domain Modeling](skills/domain-modeling/SKILL.md). It records agreed terms as you go and asks before writing each architecture decision record.

```text
Use $grilling to challenge my export design.
Use $grill-with-docs to clarify when an order counts as cancelled.
```

[Show Me](skills/show-me/SKILL.md) explains a topic with code sketches, diagrams or focused HTML. It can be selected automatically or invoked directly.

```text
Use $show-me to show how requests move through this service.
```

[Writing for Agents](skills/writing-for-agents/SKILL.md) helps write and review instructions that agents read. Codex can select it automatically for skills, `AGENTS.md` and `CLAUDE.md`. Invoke it explicitly for other documents.

```text
Use $writing-for-agents to review this spec for ambiguous completion criteria.
```

### Multi-session planning

Explicitly invoke [Wayfinder](skills/wayfinder/SKILL.md) to map decisions across sessions. Configure the issue tracker with [Setup Matt Pocock Skills](skills/setup-matt-pocock-skills/SKILL.md) first. Chart the map in one session, then resolve one decision ticket per session. Research tickets can run in parallel.

[Research](skills/research/SKILL.md) records findings from primary sources. [Prototype](skills/prototype/SKILL.md) helps you choose how a design should look or behave. Implementing the chosen design requires explicit authorization.

```text
Use $wayfinder to map the decisions needed to migrate our billing system.
Use $wayfinder to continue the billing migration map in issue #42.
```

### Specs, tickets and issue triage

Invoke these skills explicitly.

- [Setup Matt Pocock Skills](skills/setup-matt-pocock-skills/SKILL.md) configures the project's tracker and domain documentation. It also configures label mappings when Triage is installed.
- [To Spec](skills/to-spec/SKILL.md) records settled decisions after confirming where to test the feature. With explicit authorization it publishes one issue using the project's `ready-for-agent` label. If automated workers watch that label, exclude parent specs from their queue to avoid starting the whole build.
- [To Tickets](skills/to-tickets/SKILL.md) splits a conversation, plan or spec into independently testable tickets. Show Me diagrams branching dependencies. Approve the breakdown and destination together to publish. The skill reports which tickets can start and stops there.
- [Triage](skills/triage/SKILL.md) assesses issues and optionally external pull requests. During an interview it records agreed glossary terms inline and asks before writing each ADR.

```text
Use $setup-matt-pocock-skills to configure this project.
Use $to-spec to publish our agreed export design as one tracker issue.
Use $to-tickets to break spec #42 into tickets for review.
Use $triage to investigate issue #42.
```

### Architecture surveys

Explicitly invoke [Improve Codebase Architecture](skills/improve-codebase-architecture/SKILL.md) to find modules that could hide more complexity behind a smaller interface. The temporary HTML report compares designs, explains what each change must preserve and can recommend leaving the code alone. Styling and Mermaid diagrams load from CDNs.

Choose a candidate to explore it through an interview. The skill records agreed glossary terms, asks before each ADR and leaves implementation for later.

```text
Use $improve-codebase-architecture to survey the order intake workflow.
```

### Implementation and review

Explicitly invoke [Implement](skills/implement/SKILL.md) on a clean working tree with an agreed plan, spec or ticket. It commits verified work on the current branch, reviews the session's commits and commits verified fixes separately. It leaves pushing and tracker updates to you.

For a spec already split into tickets, explicitly invoke [Implement Spec](skills/implement-spec/SKILL.md) on a clean working tree. Choose a base branch for the run. Agents build unblocked tickets in parallel worktrees and merge them into one integration branch for a single full-spec review. External writes require explicit authorization covering the planned PR or tracker updates.

[TDD](skills/tdd/SKILL.md) reuses confirmed test boundaries and consults [Codebase Design](skills/codebase-design/SKILL.md) when the interface is uncertain. [Code Review](skills/code-review/SKILL.md) checks standards and requirements independently. TDD and the Standards reviewer apply relevant [handbook principles](knowledge/principles/) unless explicit project rules override them.

```text
Use $implement to build ticket #42.
Use $implement-spec to build spec #57 from its linked tickets.
Use $code-review to review changes since main.
```

### Handoffs

Explicitly invoke [Handoff](skills/handoff/SKILL.md) to carry the current conversation into another session. It returns a link to a redacted Markdown file in the operating system’s temporary directory. Open or copy it before temporary files are cleared.

```text
Use $handoff to prepare the next session for debugging the export timeout.
```

### Retrospectives

Explicitly invoke [Retro](skills/retro/SKILL.md) to review the current coding session or a named earlier session. It ranks improvements to the agent's environment by severity and gives evidence, impact and a proposed change for each. Applying a proposal requires an explicit request.

```text
Use $retro to investigate why we kept missing the same failing check.
```

### Sources

The interview, writing, planning, research, prototyping, issue tracking, architecture survey, implementation, design, review, handoff and retrospective skills adapt [Matt Pocock's skills at 688f28b](https://github.com/mattpocock/skills/tree/688f28b1fffc493a91d0d92f4a41ec1a8a853194/skills). Show Me adapts [HumanLayer's skill at 4d69d20](https://github.com/humanlayer/skills/tree/4d69d20f6e9b57b4fcf0d501ccfb1be961f0f329/plugins/show-me). All skills run from local instructions.

## Knowledge library

Start with `knowledge/principles/<slug>/PRINCIPLE.md` for the rule, its rationale, applicability, tradeoffs and solution.
**Recognition signals** describe observable clues. Confirm them against the actual contract before reporting a problem.
Use the descriptions under **Examples** to select a sibling Markdown file only when its implementation detail matters.
Link to the entry point for general guidance and directly to a sibling for a specific technique.
Python snippets illustrate individual contracts and may assume surrounding domain types, imports and test fixtures.

Some principle folders also contain an optional `REFERENCES.md` for human readers.
It collects sources, relevant segments, corrections and limits of the evidence.
Agents should open it only when asked about sources or researching the principle itself.
Keep research notes and external citations there so the principle and examples stand on their own.

### Principles

| Principle | One-line statement |
|---|---|
| [Boundary Validated State](knowledge/principles/boundary-validated-state/PRINCIPLE.md) | Core logic should receive values whose required invariants have already been validated at a clear boundary |
| [Explicit Operational Contracts](knowledge/principles/explicit-operational-contracts/PRINCIPLE.md) | Public interfaces must declare their optionality, failure modes, and pre/post-conditions explicitly |
| [Composition Defines Variation](knowledge/principles/composition-defines-variation/PRINCIPLE.md) | Choose a representation that matches what varies independently of the caller |
| [Configuration Is a Contract](knowledge/principles/configuration-is-a-contract/PRINCIPLE.md) | Configuration is a first-class contract: validate it at load time, fail fast, and never leak raw settings into core logic |
| [Bulk Operations Preserve Intent](knowledge/principles/bulk-operations-preserve-intent/PRINCIPLE.md) | Independent collection transforms should express their intent at the collection level, not row by row |
| [Failures Are Observable and Actionable](knowledge/principles/failures-are-observable-and-actionable/PRINCIPLE.md) | Preserve enough context to identify the failure and decide how to respond |
| [Verification Is Part of the Change](knowledge/principles/verification-is-part-of-the-change/PRINCIPLE.md) | A change is only complete when its affected contracts are verified by focused tests or a quality gate |
| [Decisions Use Available Information](knowledge/principles/decisions-use-available-information/PRINCIPLE.md) | Use only data available at the decision time |
| [Serving Preserves the Model Contract](knowledge/principles/serving-preserves-the-model-contract/PRINCIPLE.md) | Preserve feature compatibility and safe execution across deployment |
| [Refactoring Simplifies the Whole Workflow](knowledge/principles/refactoring-simplifies-the-whole-workflow/PRINCIPLE.md) | Trace callers and consumers to remove unnecessary handoffs |

### Implementation examples

| Solution | Resolves |
|---|---|
| [Ordered feature schema](knowledge/principles/serving-preserves-the-model-contract/ordered-feature-schema.md) | Reject reordered features before positional inference despite a matching column count. |
| [Stale fallback](knowledge/principles/failures-are-observable-and-actionable/stale-fallback.md) | Compare silently training on old data with failing the current run. |
| [Publication preconditions](knowledge/principles/explicit-operational-contracts/publication-preconditions.md) | Reject an invalid document before invoking a publisher with external effects. |
| [Point in time availability](knowledge/principles/decisions-use-available-information/point-in-time-availability.md) | Exclude a candle before its close is published, even when its index precedes the decision. |
| [Ready execution state](knowledge/principles/boundary-validated-state/ready-execution-state.md) | Move repeated checks out of order submission while preserving symbol validation. |
| [Validated Configuration Loader](knowledge/principles/configuration-is-a-contract/validated-configuration-loader.md) | Raw settings leaking into core logic |
| [Validated Parameter Object](knowledge/principles/boundary-validated-state/validated-parameter-object.md) | Shared validation of search terms and page numbers |
| [Explicit Absence Model](knowledge/principles/boundary-validated-state/explicit-absence-model.md) | Ambiguous `None` that conflates missing, empty, and unknown |
| [Actionable Domain Failure](knowledge/principles/failures-are-observable-and-actionable/actionable-domain-failure.md) | Swallowed or vague errors lacking recovery context |
| [Strategy Injection](knowledge/principles/composition-defines-variation/strategy-injection.md) | Conditionals or inheritance hiding a behavior variant |
| [Registry-Based Selection](knowledge/principles/composition-defines-variation/registry-based-selection.md) | Selecting a formatter by name without masking construction errors |
| [Bulk Transformation Pipeline](knowledge/principles/bulk-operations-preserve-intent/bulk-transformation-pipeline.md) | Row-by-row loops over independent collection transforms |
| [Policy Pipeline](knowledge/principles/composition-defines-variation/policy-pipeline.md) | Interleaved policy checks and business logic |
| [External Service Boundary](knowledge/principles/explicit-operational-contracts/external-service-boundary.md) | Core logic coupled directly to external service clients |
| [Functional Core and Imperative Shell](knowledge/principles/refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md) | Decisions mixed with I/O and shared mutation |
| [Type Object](knowledge/principles/composition-defines-variation/type-object.md) | Data-only subclasses and scattered category-to-settings tables |
| [Explicit Event Dispatch](knowledge/principles/composition-defines-variation/explicit-event-dispatch.md) | Publisher-to-subscriber coupling with unclear delivery and failure semantics |
| [Separate Read and Write Models](knowledge/principles/explicit-operational-contracts/separate-read-and-write-models.md) | Validated updates and queries forced through one unsuitable model |
| [Transactional Unit of Work](knowledge/principles/failures-are-observable-and-actionable/transactional-unit-of-work.md) | Multiple side effects with no atomicity guarantee |
| [Focused Test Matrix](knowledge/principles/verification-is-part-of-the-change/focused-test-matrix.md) | Test suites that don't map to behavioral contracts |
