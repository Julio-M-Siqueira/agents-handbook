# Strategy Injection

An orchestrator embeds several behavior variants through conditionals, subclass overrides, or direct construction of concrete collaborators.

## Use when

- Behavior varies while the surrounding workflow remains stable.
- Variants need independent tests.
- A subclass exists mainly to replace one method.

## Avoid when

- The variation is a one-off branch with no likely reuse.
- The collaborator would need access to most of the orchestrator's private state.

## Tradeoffs

Adds one explicit dependency and a small interface, but makes variation visible and testable.

## Solution

Define a narrow behavior contract and provide the implementation as a collaborator. Keep orchestration responsible for sequence and outcome, while the strategy owns the variable behavior.

First identify responsibilities in the complete affected workflow. Extracting a strategy is not architectural completion if unnecessary reloads, handoffs, or hidden computation remain. Keep major stages explicit in orchestration and justify any retained adapter; do not introduce a strategy solely to reduce the patch or move an existing method.

In Python, the collaborator may be a function when it has no identity or lifecycle beyond that behavior. Use a `Protocol` or a callable type to make the contract explicit; use a class when the variant owns state, dependencies, or more than one coherent operation.

Place a structural protocol near the consumer when the consumer owns the required shape or must accept implementations from another library without changing them. Use an abstract base class when the application owns an implementation family and needs nominal membership, shared construction rules, or runtime enforcement. Both choices still require one coherent responsibility and substitutable behavior.

## Example

The formatter has one operation, so even a plain function can satisfy the callable protocol. The pricing service below uses a named method. Both leave selection to the caller.

```python
from typing import Protocol


class Formatter(Protocol):
    def __call__(self, report: Report) -> str: ...


class ReportService:
    def __init__(self, formatter: Formatter) -> None:
        self._formatter = formatter

    def render(self, report: Report) -> str:
        return self._formatter(report)
```

```python
class PricingService:
    def __init__(self, policy: PricingPolicy) -> None:
        self._policy = policy

    def quote(self, order: Order) -> Money:
        return self._policy.price(order)
```

## Principle

[Composition Defines Variation](PRINCIPLE.md)
