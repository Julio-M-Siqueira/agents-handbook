# Agents Handbook

This repository maintains Codex instructions, reusable skills, architectural guidance and project-specific settings. Edit the handbook here and use the [sync script](scripts/sync-codex.ps1) to publish approved changes.

## Repository layout

| Directory | Contents |
|---|---|
| [global](global/AGENTS.md) | Shared Codex instructions for configuration ownership and failure handling |
| [skills](skills/) | Reusable skill packages |
| [knowledge](knowledge/principles/) | Architectural principles, optional examples and human reading notes |
| [projects](projects/) | Project instructions and sync manifests |
| [scripts](scripts/) | Codex synchronization and regression tests |

## Skills

[Visual Explanation](skills/visual-explanation/SKILL.md) explains software behavior, architecture and proposed changes using code sketches, tables, Mermaid diagrams or self-contained HTML. The [structural view guide](skills/visual-explanation/references/structural-views.md) covers calls, data flow, contracts, file responsibilities and UI state.

```text
Use $visual-explanation to show how requests move through this service.
Use $visual-explanation to compare these two proposed component structures.
```

## Registered projects

Each bundle contains instructions for the target repository root and a manifest with its repository path.

| Project | Instructions | Sync manifest |
|---|---|---|
| algotrading-backend | [AGENTS.md](projects/algotrading-backend/AGENTS.md) | [project.json](projects/algotrading-backend/project.json) |
| algotrading-research | [AGENTS.md](projects/algotrading-research/AGENTS.md) | [project.json](projects/algotrading-research/project.json) |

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

---

## Sync

The [sync script](scripts/sync-codex.ps1) deploys handbook content into the agent's configuration
directory (`~/.codex/`) and into registered project roots. Agents must ask permission before running even a preview.
Follow the [repository instructions](AGENTS.md). On approval, stage only the approved handbook changes and review the dry run before applying.
While permission is pending or denied, leave changes unstaged and skip synchronization.

**Dry run (preview what will change):**

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1
```

**Sync global instructions and knowledge only:**

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1 -Global
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1 -Global -Apply
```

Use this scope for handbook-wide guidance changes. It skips skills and project bundles,
including their repository destinations. Add `-Skill` or `-Project` to include explicitly
selected bundles alongside global instructions and knowledge.

**Apply the full sync:**

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1 -Apply
```

**Sync a single project bundle**

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1 -Project algotrading-backend
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1 -Project algotrading-backend -Apply
```

**Sync the visual explanation skill**

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1 -Skill visual-explanation
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-codex.ps1 -Skill visual-explanation -Apply
```

`-Skill` and `-Project` accept comma-separated names. When either filter is present the script
synchronizes only those targets unless `-Global` is also present; an unfiltered run publishes
the complete managed architecture. Before publishing anything, both dry run and apply validate
all selected manifests, required sources, and repository destinations.
Each selected manifest's `repositoryPath` must be a configured, fully qualified path to an existing
repository directory. Placeholder, blank, relative, and nonexistent destinations are rejected;
sync does not create missing repository roots. Unselected bundles do not need to be configured
for a filtered run.

**A full sync deletes local-only user configuration.** It mirrors all non-dot entries under
`~/.codex/skills`, `agents`, and `rules`, including personal skills. It replaces knowledge and
selected project bundles and removes obsolete cached bundles identified by `project.json`.
System skills under `.system`, plugins, sessions, credentials, and runtime settings stay outside
these directories' cleanup scope.

Global and registered repository roots mirror `AGENTS.md` and `AGENTS.override.md`.
Removing either source deletes its installed copy. Keep the project manifest until you have
synced the removal. An unregistered repository is never inferred from a cached manifest.
Project-only runs use the previously installed bundle to identify obsolete exports, preserving
exports still present elsewhere in the handbook. Use a full run to clean up unknown local
entries and deleted shared skills.

Review every `DELETE` in the preview. A directory deletion includes its contents. Before
applying changes, the script backs up existing targets under
`~/.codex/backups/agents-handbook/<timestamp>-<unique-id>/`.

**Validate sync changes in both supported PowerShell runtimes:**

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\tests\test-sync-codex.ps1
pwsh -NoProfile -File .\scripts\tests\test-sync-codex.ps1
```

These regression checks use isolated temporary fixtures. They cover selection and automatic cleanup,
configuration/source rejection before writes, dry-run behavior, and preservation of separate backups
when repeated runs share a timestamp. They do not publish to configured Codex or project destinations.

---

## Adding a new skill

1. Create `skills/<your-skill>/SKILL.md` with YAML frontmatter (`name`, `description`) and your workflow instructions.
2. Create `skills/<your-skill>/agents/openai.yaml` with `display_name`, `short_description`, and `default_prompt`.
3. Follow the sync workflow above with `-Skill <your-skill>`.

## Adding a new project bundle

1. Create `projects/<project>/project.json` with `id`, `repositoryPath`, and `description`.
2. Add an `AGENTS.md`, and optionally `skills/`, `agents/`, and `rules/` subdirectories.
3. Follow the sync workflow above with `-Project <project>`.
