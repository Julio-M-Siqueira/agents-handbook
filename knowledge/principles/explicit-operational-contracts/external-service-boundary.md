# External Service Boundary

Domain code receives third-party SDK objects, provider-specific errors, or transport payloads directly. A provider change then spreads through callers and tests.

## Use when

- Provider data structures or errors appear in more than one domain-facing module.
- Business logic needs a stable, testable capability rather than a provider client.
- A provider replacement should affect one integration module.

## Avoid when

- A one-off infrastructure script is the only consumer.
- The proposed interface merely renames every provider method without establishing a domain boundary.

## Tradeoffs

The adapter introduces an owned interface and translation code. It is valuable when it prevents provider concepts from becoming part of the application's operational contract.

## Solution

Define the narrow capability the domain needs, then implement it in one owned adapter or facade. Translate requests into the provider's format and translate successful responses and provider failures back into domain vocabulary at that boundary.

Keep provider-specific error types inside the adapter. A single concrete adapter can own this translation. Introduce a separate interface such as `Payments` below when multiple implementations have a concrete purpose, such as a provider adapter and an in-memory adapter for testing domain decisions.

## Example

This adapter assumes the provider returns only declined or authorized results. Handle any pending state explicitly before reading the authorization ID. A timeout can occur after the provider acts, so reconcile the reference before retrying.

```python
from typing import Protocol


class Payments(Protocol):
    def authorize(self, amount_cents: int, reference: str) -> str: ...


class ProviderPayments:
    def __init__(self, client: ProviderClient) -> None:
        self._client = client

    def authorize(self, amount_cents: int, reference: str) -> str:
        try:
            response = self._client.create_charge(amount=amount_cents, key=reference)
        except ProviderTimeout as error:
            raise PaymentUnavailable(reference) from error
        if response.state == "declined":
            raise PaymentDeclined(reference)
        return response.authorization_id
```

## Principle

[Explicit Operational Contracts](PRINCIPLE.md)
