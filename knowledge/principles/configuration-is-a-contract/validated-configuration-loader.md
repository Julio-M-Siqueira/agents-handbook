# Validated Configuration Loader

Application code reads raw configuration values directly and repeats defaults, parsing, or validity checks at the point of use.

## Use when

- More than one consumer needs the same setting.
- Values require parsing, cross-field validation, or normalization.
- Invalid configuration should prevent startup or an operation.

## Avoid when

- The value is an intrinsic algorithmic constant with no operational reason to vary it.
- A framework already supplies an authoritative validated settings object: reuse it and the direct-handoff guidance rather than introducing another loader or schema.

## Tradeoffs

Introduces a schema and loading step, but removes raw configuration handling from core logic.

## Solution

Parse each raw string once. Supply a default only when its key is absent, then validate the resulting value before constructing settings.

## Example

A fallback such as `int(raw.get("RETRY_ATTEMPTS") or "3")` silently accepts an empty string. Both loaders below preserve the distinction between absent and malformed input.

```python
@dataclass(frozen=True)
class RetrySettings:
    attempts: int
    delay_seconds: float


def load_retry_settings(raw: Mapping[str, str]) -> RetrySettings:
    attempts = int(raw.get("RETRY_ATTEMPTS", "3"))
    if attempts < 1:
        raise ValueError("RETRY_ATTEMPTS must be at least 1")
    return RetrySettings(attempts=attempts, delay_seconds=1.0)
```

```python
@dataclass(frozen=True)
class CacheSettings:
    ttl_seconds: int


def load_cache_settings(raw: Mapping[str, str]) -> CacheSettings:
    ttl = int(raw.get("CACHE_TTL_SECONDS", "300"))
    if ttl <= 0:
        raise ValueError("CACHE_TTL_SECONDS must be positive")
    return CacheSettings(ttl_seconds=ttl)
```

## Principle

[Configuration Is a Contract](PRINCIPLE.md)
