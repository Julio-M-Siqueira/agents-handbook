# Policy Pipeline

Boolean flags and nested conditionals select or combine rules inside an otherwise stable workflow. Adding a rule increases branching and makes rule order hard to test.

## Use when

- Rules can be added, removed, or ordered independently.
- Configuration selects from an explicit set of trusted rules.
- Every caller should receive the same rule order and failure contract.

## Avoid when

- One conditional expresses a stable, local domain decision.
- A boolean is an ordinary domain fact rather than a switch between independently varying algorithms. A boolean field alone is not a reason to extract policies.
- Rules require hidden shared mutable state or an unclear execution order.

## Tradeoffs

The pipeline makes rule order and selection explicit. Its result/failure contract needs focused tests; configured selection adds a registry and its validation cost only when required.

## Solution

Represent each rule as a small callable with one explicit result contract. Run the sequence in order, stopping at the first failure. When configuration selects policy names, resolve those names at the boundary through a validated registry; a fixed sequence needs no registry.

In a **check-only** pipeline, each policy inspects a request and either returns normally or raises a denial. It does not transform the request.

A check policy raises a meaningful denial error when its rule fails; successful checks return normally. A transformation policy has a different contract, such as `Callable[[Request], Request]`: pass each returned value into the next policy and return the final value. Discarding these results loses the transformations. A Strategy selects one algorithm; a policy pipeline composes several rules.

Resolve configured policies before running the pipeline.

## Example

If a policy returns a sanitized copy, the loop below discards it. For a transformation pipeline, assign `request = policy(request)` on each iteration and return the final request.

```python
from collections.abc import Callable, Sequence

Policy = Callable[[Request], None]


def apply_policies(request: Request, policies: Sequence[Policy]) -> None:
    for policy in policies:
        policy(request)
```

## Principle

[Composition Defines Variation](PRINCIPLE.md)
