# Explicit Operational Contracts

A unit of code should declare the inputs, outputs, failure modes, and side effects that its caller must understand to use it safely.

A contract is stronger than a type annotation. It includes the valid state of each input, the result that is produced, the errors that may occur, and whether the operation reads, writes, or contacts an external system.

## Why

Implicit contracts force callers to infer behavior from implementation details. This creates defensive code, duplicated validation, and accidental coupling. Explicit operational contracts make units easier to compose, test, replace, and review.

## Recognition signals

- Callers probe an `Any` value or untyped mapping to discover required fields and result shapes.
- The same `None` return can mean a missing record, an unavailable dependency or a successful operation with no result.
- A partial update treats an omitted field and a request to clear it identically.
- A calculation reads a clock, contacts a service or mutates shared state that its callers cannot anticipate.
- Callers rely on undocumented exception types, write order or partial effects after a failure.

## Use when

Callers need to distinguish success, absence, failure or externally visible effects.

## Avoid when

A new wrapper would duplicate a native result or failure that already conveys everything callers need.

## Tradeoffs

Precise contracts simplify recovery and testing. Extra result variants and adapters increase the compatibility surface.

## Solution

- Prefer precise types and domain values over generic containers and `Any`.
- Keep public operations narrow enough that their behavior can be stated clearly.
- Ask for the weakest input capability the operation actually needs and return the strongest honest result guarantee. Do not require a concrete collection, parent object, or provider response when a narrow value or capability suffices; do not promise more than the implementation establishes.
- Separate raw input from validated operational state; see [Boundary Validated State](../boundary-validated-state/PRINCIPLE.md).
- Return a meaningful result or raise a meaningful domain error. Avoid ambiguous `None` results for operations that must succeed.
- Document public APIs when names and types cannot state the contract completely.
- Keep side effects visible at the unit boundary and inject collaborators that perform them.
- Constructing a domain value should not secretly send a welcome email or publish other application effects. Sequence those effects explicitly where callers can understand failures and partial completion; resource acquisition can legitimately belong to a documented lifecycle boundary.
- Separate calculations from effects when that exposes a useful contract: acquire external inputs in the application layer, then pass values to deterministic decision functions. Injecting a repository or predictor does not make its call pure. See [Functional Core and Imperative Shell](../refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md).
- Keep attribute-like access unsurprising: expensive reads and remote calls should be explicit operations, not hidden in a property. Acquire asynchronous inputs in an asynchronous application boundary and pass their values to synchronous policy when the policy itself needs no I/O; do not bridge a running event loop with a hidden `asyncio.run` call.
- When caching affects the result, establish required freshness, identity, capacity, and invalidation behavior. A cache decorator does not establish those contracts, and a TTL is not a universal requirement or proof of freshness.
- Module-level instances and lazy singletons still have shared state and lifetime. Establish who creates, resets, releases, and may concurrently use them; moving state into a module does not isolate tests or establish thread safety.
- Name the lifetime and owner of mutable accumulators. Reset or replace them at the documented batch/epoch/request boundary; replacement preserves behavior only if callers do not rely on identity or aliases.
- Distinguish required behavior from accidental helpers, schemas, intermediate files, and compatibility layers. Trace real callers and consumers before removing or retaining them; their existence alone is not a compatibility requirement.
- Name major computational stages and expose their data flow. Separate persistence required for publication, provenance, restart, or external consumers from temporary transport between consecutive computations. See [Refactoring Simplifies the Whole Workflow](../refactoring-simplifies-the-whole-workflow/PRINCIPLE.md).

## Read models and event history

Use [Separate Read and Write Models](separate-read-and-write-models.md) when validated updates and query/reporting shapes have genuinely different needs. A projection's identity, freshness, and failure behavior are part of its contract; logical separation does not require different databases or services.

An event history records facts from which state can be reconstructed. Define event order, identity, schema evolution, and replay semantics before treating it as authoritative. Replaying state must not replay external effects; snapshots, commands, local event notifications, and durable fact history serve different responsibilities. An in-memory demonstration proves neither durable append nor concurrent-write safety. See [Explicit Event Dispatch](../composition-defines-variation/explicit-event-dispatch.md).

## Limits

- Small private helpers may rely on a nearby, stronger enclosing contract.
- A best-effort operation may intentionally return a partial result, but must make that status explicit.
- Dynamic extension points may accept broad types at the boundary, then normalize them to a narrow internal contract.

## Examples

- [External Service Boundary](external-service-boundary.md) — Keep a provider timeout distinct from a declined payment.
- [Separate Read and Write Models](separate-read-and-write-models.md) — Keep a query projection out of the write contract and account for stale reads.
- [Publication preconditions](publication-preconditions.md) — Reject an invalid document before invoking a publisher with external effects.

## Related

- [Boundary Validated State](../boundary-validated-state/PRINCIPLE.md)
- [Validated Configuration Loader](../configuration-is-a-contract/validated-configuration-loader.md)
- [Actionable Domain Failure](../failures-are-observable-and-actionable/actionable-domain-failure.md)
- [Explicit Absence Model](../boundary-validated-state/explicit-absence-model.md)
- [Functional Core and Imperative Shell](../refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md)
- [Failures Are Observable and Actionable](../failures-are-observable-and-actionable/PRINCIPLE.md)
- [Strategy Injection](../composition-defines-variation/strategy-injection.md)
- [Transactional Unit of Work](../failures-are-observable-and-actionable/transactional-unit-of-work.md)
- [Functional Core and Imperative Shell](../refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md)
- [Refactoring Simplifies the Whole Workflow](../refactoring-simplifies-the-whole-workflow/PRINCIPLE.md)
- [Focused Test Matrix](../verification-is-part-of-the-change/focused-test-matrix.md)
