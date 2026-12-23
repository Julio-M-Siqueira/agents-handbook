# Failures Are Observable and Actionable

A failure should preserve enough context for a caller or operator to understand what failed, why it failed, and what action is appropriate, without exposing sensitive data. Failure handling should be proportional to the execution context and preserve the meaning of the requested result.

A safeguard needs a concrete failure scenario and an invariant to protect. Ordinary exception propagation is sufficient when it already produces the required unsuccessful outcome and useful diagnostic context.

## Why

Silent fallback, broad exception handling, and vague messages turn correctable faults into long investigations. Additional recovery paths can also obscure errors: a batch job may finish successfully after skipping required inputs, substituting defaults, or loading results from an earlier run.

Every additional branch, status flag, and exception wrapper creates behavior that must be understood and maintained. Its value comes from protecting a required contract, improving a caller's decision, or supplying missing diagnostic context. The possibility that an operation might raise an exception does not, by itself, justify another abstraction.

Research and batch workloads often benefit from stopping on an unexpected error. A failed experiment remains visibly incomplete. A plausible result computed from stale or partial inputs can be harder to detect and may invalidate later conclusions. Streaming and online workloads may need continued availability, but continuation must still preserve their data and side-effect contracts.

## Recognition signals

- A broad handler returns an empty collection, skips an item or reports success after a required step failed.
- A failed rebuild leaves an older artifact that a later command selects as the current result.
- A timeout triggers another external write before the first attempt’s outcome is known.
- A generic wrapper or cleanup error obscures the original cause, affected input or safe recovery action.
- A status flag duplicates ordinary exception propagation without changing what the caller can decide.

## Use when

A failure affects the validity of a result, the safety of a retry or the next action an operator can take.

## Avoid when

Native propagation already preserves the cause and stops the affected operation. Avoid extra recovery layers without a concrete failure scenario.

## Tradeoffs

More context can shorten diagnosis. Every fallback introduces a result that callers must distinguish and verify.

## Solution

- Identify the failure scenario, protected invariant, and affected caller before introducing defensive behavior.
- Compare the proposed handling with normal propagation. If it adds no required behavior or useful context, omit it or remove it.
- Catch only errors that the current layer can handle, translate, or enrich. Preserve the original cause and avoid repeated translation at every layer.
- Use domain-specific error types where callers need distinct behavior. Log at the boundary with operational context; avoid logging and rethrowing the same failure at every layer.
- Keep boundary validation for external inputs, model/data compatibility, and consequential side effects. Do not repeatedly validate state already established by its owning boundary.
- For batch and research work, default to an unsuccessful outcome when required computation or publication fails. Do not convert failures to empty results, neutral values, skipped work, or older artifacts without an explicit contract.
- Make accepted recovery, retry, skip, or fallback outcomes visible to consumers through the result, provenance, or job outcome as appropriate. A warning alone is insufficient when the returned result otherwise looks complete and current.
- Retry only failures known to be transient, with a bound and a safe repeat operation. Do not retry deterministic validation errors or potentially duplicate side effects without a defined contract.
- Decorator or middleware stacking must leave authorization, transaction scope, retry boundaries, and audit behavior understandable. Verify the effective order and which effects repeat after failure; a short decorated body does not establish a safe operation.
- A command batch's failed execution and failed undo/compensation are separate outcomes. Preserve the original execution failure and report incomplete compensation; printing the failure after attempted undo does not make the requested operation successful. Keep local history editing distinct from transactional rollback and durable event replay.
- Preserve valid published artifacts when useful, but distinguish availability of previous work from successful completion of the current request.
- Introduce a context manager, state machine, or shared failure wrapper only when concrete resource ownership, lifecycle invariants, or repeated behavior justify it. Sequential execution alone is not such a requirement.

## Execution context

| Context | Default failure behavior | When additional handling is justified |
| --- | --- | --- |
| Research or batch computation | Propagate unexpected errors and fail the affected job or item visibly. | The workflow explicitly supports a bounded retry, a declared partial result, or an identified prior input, and consumers can distinguish that outcome. |
| Streaming or online service | Surface the failure and preserve the service's correctness contract. | An availability requirement supports bounded recovery, item isolation, or degraded operation with explicit semantics. |
| Irreversible side effect | Establish required preconditions before acting and preserve evidence of the outcome. | Idempotency, transaction boundaries, or recovery address a concrete risk of duplicate or partial effects. This applies to batch jobs too. |

The execution model informs the decision; it does not replace evidence about the operation. A batch payment job needs protection against duplicate transfers. A streaming calculation must not silently invent missing measurements.

## Limits

- Expected absence can be modeled as a result variant when absence is a valid domain outcome.
- An explicitly best-effort batch may continue after item failures if its output identifies omitted items and callers accept partial completion.
- A bounded retry may be appropriate for a transient read failure in any execution model, including a batch job.
- Cleanup, resource release, rollback, and protection around irreversible effects can require handling even when an exception is already visible.
- Low-level libraries may expose their native errors when higher layers can interpret them directly.
- Security boundaries may intentionally omit sensitive details from user-visible errors while retaining safe diagnostic context in logs.

## Examples

- [Actionable Domain Failure](actionable-domain-failure.md) — Translate a connection failure without losing its cause or assuming publication failed.
- [Transactional Unit of Work](transactional-unit-of-work.md) — Roll back a stock reservation if creating the corresponding order fails.
- [Stale fallback](stale-fallback.md) — Compare silently training on old data with failing the current run.

## Related

- [Boundary Validated State](../boundary-validated-state/PRINCIPLE.md)
- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
- [Focused Test Matrix](../verification-is-part-of-the-change/focused-test-matrix.md)
- [External Service Boundary](../explicit-operational-contracts/external-service-boundary.md)
