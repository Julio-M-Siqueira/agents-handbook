# Serving Preserves the Model Contract

A served prediction must identify its model and compatible feature/preprocessing contract. Its external effects must obey the execution system's ordering, repeat-safety, and risk requirements.

## Why

A model can load successfully while consuming reordered columns or different preprocessing. A valid prediction can still create duplicate effects after a timeout. Promotion and execution therefore need observable compatibility and side-effect contracts.

## Recognition signals

- The model loads successfully even when feature order, category encoding, missing-value rules or preprocessing versions differ from training.
- An artifact can be promoted or rolled back independently of the schema and configuration it requires.
- Repeated or out-of-order triggers, partial fills or a restart can submit the same action twice because identity or deduplication state is lost.
- A submission timeout leaves no way to reconcile the external result with the original signal or risk decision.
- Queue growth makes inputs stale, but stage latency, dropped work or the model version behind a decision cannot be reconstructed.

## Use when

An inference result is served, promoted, or used to initiate an external action.

## Avoid when

Offline scoring without external effects does not need an order lifecycle. Canary, shadow, circuit breakers, and fallback are mechanisms to select for demonstrated requirements, not mandatory infrastructure for every model. Research failures normally stop the affected operation.

## Tradeoffs

Version checks and reconciliation add latency and operational work. They protect against incompatible predictions and duplicate effects.

## Solution

- Version model, preprocessing, ordered feature schema, and training provenance together. Record artifact/run identity in serving outcomes without exposing secrets.
- Preserve transform order, encoding, missing-value semantics, and point-in-time availability between training and serving.
- Promote a built, identified artifact; separate development, paper, and live environments and their credentials. Rollback restores a compatible artifact/configuration combination.
- Define latency budgets and bounded resource use where availability requires them; make queue shedding, stale-input treatment, and out-of-order handling explicit.
- Enforce risk preconditions at the boundary owning external effects. A retry after an uncertain outcome requires idempotency or reconciliation, not merely another request.
- Preserve operator evidence of model version, signal identity, latency, risk decision, execution result, and reconciliation state. Define halt/fail-closed behavior from actual requirements.

## Examples

- [Ordered feature schema](ordered-feature-schema.md) — Reject reordered features before positional inference despite a matching column count.

## Related

- [Decisions Use Available Information](../decisions-use-available-information/PRINCIPLE.md)
- [Failures Are Observable and Actionable](../failures-are-observable-and-actionable/PRINCIPLE.md)
- [External Service Boundary](../explicit-operational-contracts/external-service-boundary.md)
