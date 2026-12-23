# Ready execution state

Move repeated checks out of order submission while preserving symbol validation.

A nullable input forces every consumer to decide whether execution is safe.

```python
def process_order(
    order: Order | None,
    broker: BrokerClient | None,
) -> ExecutionResult:
    if order is None:
        raise ValueError("Order is required")

    if order.symbol is None:
        raise ValueError("Order symbol is required")

    if broker is None:
        raise ValueError("Broker client is required")

    ...
```

For typed inputs with a real order and broker, enforce the symbol requirement at construction. This version also rejects an empty symbol. Confirm that stronger rule before migrating.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class ReadyOrderExecution:
    order: Order
    broker: BrokerClient

    def __post_init__(self) -> None:
        if not self.order.symbol:
            raise ValueError("Order symbol is required")
```

```python
def process_order(ctx: ReadyOrderExecution) -> ExecutionResult:
    return ctx.broker.submit(ctx.order)
```

When the boundary accepts optional fields, narrow them first.

```python
@dataclass(frozen=True)
class RawExecutionContext:
    order: Order | None
    broker: BrokerClient | None


@dataclass(frozen=True)
class ReadyExecutionContext:
    order: Order
    broker: BrokerClient


def prepare_execution_context(raw: RawExecutionContext) -> ReadyExecutionContext:
    if raw.order is None:
        raise ValueError("Order is required")

    if raw.broker is None:
        raise ValueError("Broker client is required")

    return ReadyExecutionContext(order=raw.order, broker=raw.broker)
```

This last helper proves presence only. If the order type permits a missing symbol, construct `ReadyOrderExecution` after narrowing or validate the symbol in the factory. Type annotations alone do not enforce either check.

## Principle

[Boundary Validated State](PRINCIPLE.md)
