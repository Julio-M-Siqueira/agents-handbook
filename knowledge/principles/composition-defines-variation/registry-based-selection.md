# Registry-Based Selection

A growing conditional chain selects an implementation from a name, type, or configuration value.

## Use when

- New implementations are added independently.
- Selection comes from configuration or an external request.
- Conditional selection is repeated across callers.

## Avoid when

- Construction requires a complex lifecycle better owned by a factory.
- The mapping is dynamic, untrusted, or has unclear ownership.

## Tradeoffs

Centralizes supported variants and validation, but adds a registration point that must be kept complete and tested.

## Solution

Own a mapping from validated keys to constructors or strategy instances at the extension boundary. Validate keys before the core workflow runs.

Only the lookup belongs in the unknown-key handler. A registered constructor's failure must retain its own meaning; a `KeyError` raised while loading its template is not an unsupported formatter name.

When the same registered capability drives execution, help text, validation, or discovery, derive those views from one owning registry instead of maintaining parallel lists. Keep command argument grammar with the command or its parser; the registry selects an implementation rather than interpreting every command's private arguments.

Dynamic plugin import is an additional executable extension boundary, not a property of every registry. It requires trusted selection, initialization order, compatibility, and registration/lifetime ownership. A type annotation or `type: ignore` does not validate a loaded plugin or isolate its effects. Prefer the static mapping when post-deployment extension is not required.

Selecting by a supplied name differs from dispatching an operation by argument type. For independently growing node types and operations, compare a small `match`, methods, classic Visitor, and `functools.singledispatch` before building another registry. Define what an unsupported type means; a neutral default is valid only when it preserves the operation's contract.

## Example

Putting `return FORMATTERS[kind]()` inside the try block would turn a missing constructor setting into an unsupported format. Instantiate after the lookup succeeds.

```python
FORMATTERS: dict[str, type[Formatter]] = {
    "json": JsonFormatter,
    "text": TextFormatter,
}


def resolve_formatter(kind: str) -> Formatter:
    try:
        formatter_type = FORMATTERS[kind]
    except KeyError as error:
        raise ValueError(f"Unsupported formatter: {kind}") from error
    return formatter_type()
```

## Principle

[Composition Defines Variation](PRINCIPLE.md)
