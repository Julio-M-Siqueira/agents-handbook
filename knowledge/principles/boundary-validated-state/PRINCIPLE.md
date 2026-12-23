# Boundary Validated State

Core business logic should receive values whose required invariants have already been validated at a clear boundary.

The principle is not limited to classes. It applies to any object, dependency, configuration, payload, state snapshot, or runtime handle that core code treats as operationally required.

## Why

Validate once where raw input becomes trusted state. This keeps checks consistent and catches invalid inputs before expensive or irreversible work.

## Recognition signals

- Several operations repeat the same missing-key, empty-list or `None` check and raise nearly identical errors.
- A validated configuration still exposes required values as optional, forcing each consumer to narrow them again.
- A `ready` or `connected` flag can be true while the model, client or repository remains unset.
- Core methods probe dependencies with `getattr` or `hasattr` before each operation, even though initialization already established their presence.
- A previously checked value can change before an irreversible operation. This can justify a fresh check at that boundary.

## Use when

A caller depends on required data, a ready resource or a valid state transition.

## Avoid when

Absence has domain meaning or a later mutation can invalidate an earlier check. Model absence explicitly and recheck at the new boundary.

## Tradeoffs

A dedicated validated type simplifies callers but adds construction and migration work. Reuse a trusted representation when it already proves the invariant.

## Solution

- Required values should not remain typed as optional after validation.
- Classify absence before normalizing it: use a neutral value only when it preserves meaning, retain legitimate optional domain state, and use a sentinel or result variant when distinct absence cases matter.
- Objects should be immutable when mutation could break established invariants.
- When successive computations produce different concepts, return explicit values instead of adding partially initialized fields to one shared object. A frozen dataclass does not validate its inputs or deeply freeze nested collections; establish domain invariants at the owning boundary and use immutable contents or explicit ownership. See [Functional Core and Imperative Shell](../refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md).
- Distinguish a value record from an object that owns changing domain state. Frozen dataclasses suit values, events, and configuration; a stateful aggregate needs operations that preserve its invariants, regardless of whether its implementation uses a dataclass. Public field assignment is not a substitute for those operations.
- A restorable snapshot should capture only the domain state required for the requested restoration. The state owner defines that boundary; runtime handles, caches, connections, and execution history do not automatically belong in it. Immutable containers must also contain stable values. Restoring local state does not reverse external effects; see [Transactional Unit of Work](../failures-are-observable-and-actionable/transactional-unit-of-work.md).
- Validation should occur at a clear boundary, such as parsing, construction, configuration loading, dependency initialization, request handling, or state transition.
- Core functions should accept the strongest valid type available.
- Validation errors should be raised before expensive or irreversible processing begins.
- Repeated checks for the same invariant may indicate that the domain model is too weak.
- Trace the invariant through the full affected workflow before removing checks. Revalidation is justified by new external input, mutation that can invalidate the invariant, or an independently required side-effect precondition; passing trusted state to the next function alone is not a new boundary.
- When raw input and validated state differ, separate staged types may be appropriate.
- A ready-state object or preparation helper should represent established invariants, not conceal major computational stages. Use named computations and explicit data flow; do not create staged types solely to avoid completing caller migration.
- Lazy initialization should be explicit as a lifecycle state, not leaked into every core operation.

## Limits

- Optional state is valid when absence is part of the domain behavior, not merely an initialization gap.
- Boundary adapters may validate raw input directly because validation is their primary responsibility.
- Performance-sensitive paths may keep local assertions when they document impossible states, but the upstream boundary should still establish the invariant.
- Transitional lifecycle objects may expose optional fields if the lifecycle stages are explicit and core operations accept only the ready stage.

## Examples

- [Validated Parameter Object](validated-parameter-object.md) — Validate a search request at construction so whitespace and page zero cannot reach a query.
- [Explicit Absence Model](explicit-absence-model.md) — Distinguish an omitted update from an explicit request to clear a note.
- [Ready execution state](ready-execution-state.md) — Move repeated checks out of order submission while preserving symbol validation.

## Related

- [Functional Core and Imperative Shell](../refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md)
- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
- [Validated Configuration Loader](../configuration-is-a-contract/validated-configuration-loader.md)
- [Actionable Domain Failure](../failures-are-observable-and-actionable/actionable-domain-failure.md)
