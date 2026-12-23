# Explicit Absence Model

`None` represents several different situations: omitted input, an empty collection, unavailable data, a failed lookup, or a value that was explicitly cleared. Callers repeat checks because the contract does not say which meaning applies.

## Use when

- The same nullable value causes checks in several callers.
- A public operation uses `None` for more than one outcome.
- Omitted input and an explicit null update must be distinguished.

## Avoid when

- Absence already has one clear, local meaning.
- Introducing a result type would obscure a small private helper.

## Tradeoffs

More precise result types and sentinels add vocabulary. They pay for themselves when they remove repeated branching or prevent callers from confusing absence with failure.

## Solution

Classify absence at the boundary and expose the narrowest honest contract:

- use an empty collection or neutral value only when it behaves exactly like absence;
- retain an optional field when absence is meaningful domain state;
- use a sentinel when omitted and explicitly `None` mean different things;
- for invalid required input, ordinarily raise a meaningful Python exception at the owning boundary;
- use a result variant when expected domain outcomes and their consumers justify explicit branching, rather than imposing a result-container library on every operation.

Normalize raw optional data before it reaches core operations. Do not replace `None` mechanically when the replacement changes domain meaning.

The sentinel below works on Python 3.11 and later. The distinction between omission and an explicit null is independent of the sentinel syntax.

## Example

For a stored note of `"draft"`, omitting the replacement preserves it, passing `None` clears it, and passing `""` stores an empty string. Keep the sentinel private to the adapter and use only the singleton `UNSET` for omission.

```python
class _Unset:
    pass


UNSET = _Unset()


def update_note(current: str | None, replacement: str | None | _Unset = UNSET) -> str | None:
    if replacement is UNSET:
        return current
    return replacement
```

## Principle

[Boundary Validated State](PRINCIPLE.md)
