# Functional Core and Imperative Shell

A decision function also loads inputs, mutates shared objects, queries a service, saves results, and sends notifications. Understanding its answer requires reconstructing both the calculations and the history of those effects. Testing a rule requires infrastructure doubles.

## Use when

- A business rule can be evaluated from values but is mixed with reads, writes, or notifications.
- Mutation leaves callers guessing whether an object contains raw inputs, derived features, or a completed decision.
- A model or external service produces inputs to a decision whose policy should be independently testable.

## Avoid when

- A small operation is mostly I/O and extraction would add pass-through layers without isolating meaningful calculation.
- Copying large structures would violate measured memory or latency constraints. Keep justified mutation under clear ownership instead.
- The proposed shell hides the algorithm in a generic preparation helper or lifecycle method. Named stages should remain visible.

## Tradeoffs

Explicit values and effect boundaries simplify reasoning and tests, at the cost of intermediate values and adapter contracts. `frozen=True` prevents ordinary field reassignment; it neither validates inputs nor recursively freezes contained lists or dictionaries. Use immutable field values or establish ownership explicitly. Local mutation of a newly allocated private accumulator can still produce an externally pure result.

Test the core with ordinary input/output cases, repeatability, boundary values, and input preservation. Exercise the shell through its public operation. Verify observable effects, including their order when it is part of the contract. Integration tests are still needed where real adapters define important behavior; passing fake-based orchestration tests does not verify a database or remote model.

## Solution

Keep calculations in functions that return the same result for the same inputs without changing caller-visible state. Let an outer application operation acquire inputs, call external capabilities, pass their returned values into the calculations, and publish the decision in an explicit order.

Use immutable result values where they remove ambiguity about which stage has completed. Name intermediate values so the data flow is easy to inspect. A generic composition operator, framework, or separate class for every step is unnecessary.

An injected classifier can still perform I/O. Loading a model, reading a clock, consulting randomness, or calling a remote predictor belongs outside a purportedly pure calculation; pass the relevant values in. A fixed local predictor is only calculation-like if its actual behavior is deterministic and does not mutate externally visible state.

For a workflow that loads, classifies, saves and then notifies, propagate dependency errors in order. A load or classification failure prevents saving; a save failure prevents notification. A notification failure occurs **after** saving and leaves a persisted decision. This sequence provides no atomicity or safe whole-operation retry guarantee. If delivery requirements demand those properties, establish the relevant transaction, idempotency, or outbox contract; see [Failures Are Observable and Actionable](../failures-are-observable-and-actionable/PRINCIPLE.md) and [Transactional Unit of Work](../failures-are-observable-and-actionable/transactional-unit-of-work.md).

## Example

Call `decide_review` directly with fixed flags. In a separate test, call `review_document` with a document that needs review. Make notification fail and use the store's public read operation to verify the decision remains saved after the failure. Retrying the whole operation could duplicate effects.

```python
from collections.abc import Callable
from dataclasses import dataclass


@dataclass(frozen=True)
class DocumentFacts:
    document_id: str
    missing_sections: tuple[str, ...]


@dataclass(frozen=True)
class ReviewDecision:
    document_id: str
    needs_review: bool
    reasons: tuple[str, ...]


def decide_review(
    facts: DocumentFacts, classifier_flags: tuple[str, ...]
) -> ReviewDecision:
    reasons = tuple(f"Missing section: {name}" for name in facts.missing_sections)
    reasons += classifier_flags
    return ReviewDecision(facts.document_id, bool(reasons), reasons)


def review_document(
    document_id: str,
    *,
    load: Callable[[str], DocumentFacts],
    classify: Callable[[DocumentFacts], tuple[str, ...]],
    save: Callable[[ReviewDecision], None],
    notify: Callable[[ReviewDecision], None],
) -> ReviewDecision:
    facts = load(document_id)
    classifier_flags = classify(facts)
    decision = decide_review(facts, classifier_flags)
    save(decision)
    if decision.needs_review:
        notify(decision)
    return decision
```

## Principle

[Refactoring Simplifies the Whole Workflow](PRINCIPLE.md)
