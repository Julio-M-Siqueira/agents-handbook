# Validated Parameter Object

Several operations accept the same related arguments, repeatedly validate them, or must evolve together. Their long parameter lists hide a coherent concept.

## Use when

- The values are meaningful together and travel together through several operations.
- One validation boundary can establish their shared invariants.
- Adding a field would otherwise require coordinated signature changes.

## Avoid when

- The arguments are unrelated dependencies; inject those collaborators separately.
- The object becomes a broad bag of fields used by unrelated workflows.

## Tradeoffs

Use the parameter object where an operation consumes the cohesive concept. Pass individual values to lower-level helpers that need only those values; they should not depend on an entire query just to read one field. A runtime Context Object containing clients, logging, or configuration solves a different orchestration problem.

The object makes a concept explicit and localizes validation, but it can create coupling when it crosses boundaries that need only a small subset. Keep it narrow and immutable.

## Solution

Model the related values as one immutable object that validates its own invariant at construction. Pass that object to the operations that use the whole concept.

A search service can accept a validated query without repeating checks for its required state.

Reuse an existing trusted representation when it already models the concept. Do not add a parallel schema or generic preparation context just to keep old signatures unchanged. Major computations belong in explicit operations; the parameter object carries their inputs. Renew validation when new input or mutation invalidates the established invariant, not at every function call.

## Example

The frozen dataclass prevents reassignment. The checks in `__post_init__` establish the actual invariants. Parse untyped request fields before constructing this value.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class SearchQuery:
    term: str
    page: int = 1
    include_archived: bool = False

    def __post_init__(self) -> None:
        if not self.term.strip():
            raise ValueError("Search term is required")
        if self.page < 1:
            raise ValueError("Page must be at least 1")
```

## Principle

[Boundary Validated State](PRINCIPLE.md)
