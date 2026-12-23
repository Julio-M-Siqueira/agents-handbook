# Refactoring Simplifies the Whole Workflow

During a requested refactor, optimize for the clearest, simplest architecture that satisfies the established behavioral contracts. Minimize unnecessary complexity in the resulting system—not merely disruption to its current implementation.

## Why

A small diff can preserve an expensive or confusing workflow. Merging entrypoints or extracting a shared helper may reduce textual duplication while retaining redundant loading, hidden computation, and unnecessary persistence dependencies. Architectural completion depends on the resulting responsibilities and data flow.

## Recognition signals

- Two entry points share a new helper but still load the same inputs or compute the same result twice.
- A stage writes an intermediate file solely for the next in-process stage to read, with no checkpoint or independent consumer.
- A constructor, context manager or preparation helper hides a major calculation or publication step.
- An adapter converts between equivalent representations while callers and automation continue to use the old path.
- A proposed cleanup removes a handoff that also supplied rounding, provenance, restart behavior or a downstream artifact.

## Use when

An authorized refactor changes responsibilities or handoffs across a workflow.

## Avoid when

A broader rewrite would address unrelated concerns or remove a required checkpoint. Keep a local fix when it fully resolves the issue.

## Tradeoffs

Tracing consumers takes time and a wider migration can increase risk. It can also eliminate repeated computation and unnecessary storage.

## Solution

“Optimal” means the best-supported design for the stated requirements and constraints. A small patch is appropriate when it produces the strongest design. This principle does not authorize unrelated rewrites, speculative abstractions, behavior changes, or destructive migrations.

Necessary process boundaries, memory limits, restart checkpoints, external consumers, provenance, and new trust boundaries can justify persistence or revalidation. Identify the actual requirement rather than retaining complexity simply because it exists. If constraints prevent completion, state the remaining problem, reason, and required next step; label the result partial.

- Trace the complete affected workflow before editing: configuration, data, computation, persistence, provenance, side effects, callers, and consumers. Establish required behavior from evidence, including operational and compatibility requirements.
- Design target responsibilities and data flow independently of existing file boundaries. Use a flowchart when ownership or sequencing is complex.
- Existing helpers, intermediate files, context managers, schemas, and compatibility layers must justify their continued existence. Preserve required behavior, not accidental structure.
- Compare credible alternatives when a local patch and a broader coherent refactor differ materially. Evaluate correctness, clarity, duplication, coupling, operational cost, migration risk, and verification effort.
- Keep major computation visible as named workflow stages. Resource scopes own acquisition, release, transactions, or concrete lifecycle invariants; generic preparation abstractions should not conceal the algorithm merely to share code.
- Separate value transformations from external effects when it clarifies the workflow. Named intermediate values can be easier to inspect than nested calls or a generic composition operator. Preserve justified local mutation and measured memory constraints; see [Functional Core and Imperative Shell](functional-core-and-imperative-shell.md).
- Explain retained reloads, repeated validation, duplicated state, adapters, and persistence handoffs in terms of a required contract or demonstrated constraint.
- Finish the authorized refactor across callers, tests, documentation, and automation; remove obsolete paths. Passing old tests or consolidating files alone does not prove the design problem is resolved.

## Examples

- [Functional Core and Imperative Shell](functional-core-and-imperative-shell.md) — Keep classification outside a deterministic decision and handle notification failure after saving.

## Related

- [Configuration Is a Contract](../configuration-is-a-contract/PRINCIPLE.md)
- [Boundary Validated State](../boundary-validated-state/PRINCIPLE.md)
- [Composition Defines Variation](../composition-defines-variation/PRINCIPLE.md)
- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
- [Verification Is Part of the Change](../verification-is-part-of-the-change/PRINCIPLE.md)
- [External Service Boundary](../explicit-operational-contracts/external-service-boundary.md)
- [Strategy Injection](../composition-defines-variation/strategy-injection.md)
- [Focused Test Matrix](../verification-is-part-of-the-change/focused-test-matrix.md)
