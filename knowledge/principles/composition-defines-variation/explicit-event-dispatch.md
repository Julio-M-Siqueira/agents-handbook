# Explicit Event Dispatch

A use case directly imports every email, logging, indexing, and notification implementation. Changing an independent reaction requires editing the publisher. Replacing those imports with an event bus can improve dependency direction while leaving latency, ordering, partial effects, and delivery guarantees unclear.

## Use when

- Several independent reactions should not become imports and branches in every publisher.
- Application setup can state which event facts each subscriber receives.
- Subscription ordering, failure propagation, and delivery requirements are understood.

## Avoid when

- A direct call clearly expresses the one required next step.
- Hidden event names or global registration would make a small workflow harder to trace.
- The operation needs atomic effects but the proposed bus only calls independent handlers.

## Tradeoffs

Dispatch reduces implementation coupling while adding an indirect control path. Trace the subscriptions as well as the publisher to understand its behavior. Specify whether missing subscribers are acceptable, whether all reactions are required, and how callers observe incomplete work. Continuing after failures needs an explicit partial-result policy rather than an unreported catch-and-continue loop.

Test selected event facts, invocation order, failure propagation, prevented later work, and the already-completed effects. Integration evidence remains necessary for real transports and persistence. Event-history replay reconstructs state; it should not resend notifications simply because historical events are applied again.

## Solution

Publish a narrow domain event and wire its subscribers at the application boundary. Make the execution model and failure policy explicit. For synchronous fail-fast dispatch, define the following behavior.

The caller supplies validated event facts and an ordered list of trusted subscribers. A tuple can snapshot the subscription sequence for this invocation. Each subscriber runs in that order, in the caller's execution, and its error propagates unchanged. If the second subscriber fails, the first one's effects remain and later subscribers do not run. Dispatching the same event again can repeat those effects. No queue, transaction, retry, or exactly-once guarantee is implied.

Own registration and removal where their lifetimes belong. Avoid process-global subscription lists when independent applications or tests need separate membership. If handlers can subscribe while dispatch runs, define whether that affects the current invocation. A static injected sequence, as above, often needs no registration framework.

When the requirement is to finish a request before slow reactions complete, a local synchronous loop does not satisfy it. Establish the required execution model, whether lost reactions are acceptable, and how callers observe completion or failure. A non-durable background task can fit an explicitly best-effort contract. If delivery must survive process failure, define the durable handoff, event identity, necessary authorization, repeat safety, completion visibility, and failed-delivery ownership before choosing a queue or outbox. Publishing an event after committing a record creates a possible gap between those effects; merely adding retries does not close it. A transaction/outbox or other delivery design is justified only by that required contract. See [Failures Are Observable and Actionable](../failures-are-observable-and-actionable/PRINCIPLE.md) and [Transactional Unit of Work](../failures-are-observable-and-actionable/transactional-unit-of-work.md).

## Example

If the first subscriber removes the second from the original list, the second still runs in this invocation. If it raises, the third never runs. The snapshot protects iteration, while earlier effects remain visible.

```python
from collections.abc import Callable, Sequence
from dataclasses import dataclass


@dataclass(frozen=True)
class DocumentPublished:
    document_id: str
    revision: int


Subscriber = Callable[[DocumentPublished], None]


def dispatch(
    event: DocumentPublished, subscribers: Sequence[Subscriber]
) -> None:
    for subscriber in tuple(subscribers):
        subscriber(event)
```

## Principle

[Composition Defines Variation](PRINCIPLE.md)
