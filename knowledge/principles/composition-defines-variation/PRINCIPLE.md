# Composition Defines Variation

Represent variation according to what changes: simple values for categories, cohesive objects for domain data and rules, and composed collaborators for independently varying behavior. Use inheritance when substitutability is real and the base abstraction remains coherent.

## Why

Inheritance combines a type relationship with implementation reuse. When code reuse is mistaken for a subtype contract, it hides dependencies, creates fragile base classes, and makes local changes affect distant subclasses. Choosing the actual axis of variation keeps the domain model clear and lets behavior be tested and replaced independently.

## Recognition signals

- Adding a variant requires editing parallel conditionals in several consumers.
- Subclasses override a single policy or repeat the same constructor with different category data.
- A chain of `super()` calls determines rule order, making it hard to tell which rule runs first or stops processing.
- An orchestrator constructs a concrete client internally even though callers need different implementations.
- A growing dispatch table mixes selection by name with construction, validation and execution.

## Use when

An algorithm, category, rule set or reaction changes independently of its caller.

## Avoid when

A stable branch is clearer or the proposed collaborator needs most of the caller’s private state.

## Tradeoffs

Composition isolates changes and makes variants testable. Each new collaborator also adds wiring and a control path to trace.

## Solution

- Keep orchestration focused on sequencing; place domain behavior in collaborators, strategies, validators, and adapters.
- Thin orchestration means explicit sequencing of cohesive operations, not a short wrapper around hidden work. Keep major computations visible as named stages; context managers own actual resources or lifecycle invariants rather than computational preparation merely for reuse.
- Choose collaborators from the target workflow responsibilities, not existing file boundaries. Shared code is an improvement only when it resolves the demonstrated coupling or duplication; justify remaining adapters and handoffs by identifying the contract each one protects.
- Abstract shared meaning and rules rather than merely similar code shape. Separate operations can be clearer when they produce unrelated domain values or change for different reasons, even if a loop or a few lines remain similar.
- Inject dependencies or resolve them from a narrowly owned registry rather than constructing concrete implementations in business logic.
- Keep construction ownership precise. External services and independently varying collaborators usually belong in application wiring; an aggregate may construct values whose data and lifecycle it exclusively owns. Injection does not require a container framework, and a capability interface need not prescribe the constructors of its implementations.
- Prefer one clear interface and several small implementations over a hierarchy that accumulates optional hooks.
- Use registries when selection is data-driven or configured, and validate their selection contract at the owning boundary. For typed dispatch, establish which types are supported and what an unsupported type means; a neutral default is valid only when it preserves the operation's meaning.
- Treat an abstract base class as an interface boundary, not a container for unrelated concrete behavior.
- Place a structural `Protocol` near the consumer when independently owned or third-party implementations should satisfy the contract without inheritance. Prefer an abstract base class when one owned implementation family needs nominal membership or shared lifecycle rules.

## Choose the variation axis

Establish what changes and which consumers must remain stable before selecting a pattern. Several axes can coexist in one design.

| What varies | First option to consider | Selection constraint |
| --- | --- | --- |
| A label or category | An enum or another simple value | A label alone does not need a class, registry, or strategy. |
| A category's cohesive data and rules | A shared [Type Object](type-object.md) referenced by instances | Keep the category definition separate from per-instance state; avoid subclasses that only set different field values. |
| One algorithm within stable orchestration | A function or [Strategy Injection](strategy-injection.md) | Use a class when the capability owns meaningful state, dependencies, or several coherent operations. |
| A configured name selects a known implementation | [Registry-Based Selection](registry-based-selection.md) | Validate the name before invoking the selected implementation. |
| Several independently selected rules | A [Policy Pipeline](policy-pipeline.md) | Define rule order and whether rules only check values or return transformed values. A registry is useful when named configuration actually selects rules. |
| Several independent reactions to one occurrence | [Explicit Event Dispatch](explicit-event-dispatch.md) | State synchronous versus durable delivery, subscriber lifetime, ordering, and partial-effect behavior; fewer imports do not establish delivery guarantees. |
| A natural part-whole structure | A composite with meaningful common leaf/group operations | Keep group traversal and leaf behavior coherent; a shared method name alone does not justify a recursive hierarchy. |
| Allowed transitions between states | An explicit `(state, event)` transition table with action functions | Keep per-instance state separate from shared transition definitions. State objects remain useful for substantial state-local data or behavior. |
| Model types and operations on them | Model methods, external functions with `match`, or typed dispatch | Methods fit intrinsic behavior and growing model types. External operations fit a stable model and growing operations; consider `singledispatch` when implementations need independent registration by type. Classic Visitor can retain value when its explicit visitor contract is useful. |

## SOLID as review lenses

Use SOLID to explain a demonstrated design problem, not to require a class hierarchy or an abstraction for every function.

| Lens | Evidence to inspect | Responsibility or contract to clarify |
| --- | --- | --- |
| Single responsibility (S) | One unit changes for unrelated policy, persistence, and orchestration reasons | Extract the independently changing responsibility |
| Open/closed (O) | Adding an established variant repeatedly edits stable orchestration | Inject the variation; use a registry when selection is configured |
| Liskov substitution (L) | An implementation strengthens preconditions, weakens guarantees, or changes promised side effects/failures | Restore the shared contract or separate incompatible interfaces |
| Interface segregation (I) | Consumers depend on unused methods or implementations provide meaningless stubs | Define the narrow interface the consumer actually needs |
| Dependency inversion (D) | Domain policy constructs infrastructure clients or imports their details | Inject a collaborator through a consumer-owned contract |

For substitution, test observable behavior through the same consumer; matching method signatures alone is insufficient. See [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md). Stable conditionals and cohesive concrete implementations are valid when there is no demonstrated variation pressure.

## Limits

- Inheritance is appropriate for a stable semantic "is a" relationship with true substitutability.
- Framework-required inheritance is acceptable when wrapped or isolated from domain logic.
- A small template-method base can be useful when its fixed algorithm is genuinely shared and extension points are minimal.
- An owned family of SDK resource models can share a coherent typed implementation through inheritance. Keep unrelated workflows separate and account for any coupling to a shared client.

## Examples

- [Type Object](type-object.md) — Share extension rules across albums while enforcing capacity per album.
- [Strategy Injection](strategy-injection.md) — Inject a callable formatter or a pricing policy while keeping orchestration stable.
- [Registry-Based Selection](registry-based-selection.md) — Catch unknown formatter names without masking a constructor’s own KeyError.
- [Policy Pipeline](policy-pipeline.md) — Distinguish checks that raise on denial from transformations whose return values matter.
- [Explicit Event Dispatch](explicit-event-dispatch.md) — Snapshot subscribers during dispatch and trace which effects survive a failure.

## Related

- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
- [Boundary Validated State](../boundary-validated-state/PRINCIPLE.md)
- [Configuration Is a Contract](../configuration-is-a-contract/PRINCIPLE.md)
- [Validated Parameter Object](../boundary-validated-state/validated-parameter-object.md)
- [Failures Are Observable and Actionable](../failures-are-observable-and-actionable/PRINCIPLE.md)
- [External Service Boundary](../explicit-operational-contracts/external-service-boundary.md)
- [Functional Core and Imperative Shell](../refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md)
- [Transactional Unit of Work](../failures-are-observable-and-actionable/transactional-unit-of-work.md)
