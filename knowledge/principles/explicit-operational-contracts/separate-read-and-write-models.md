# Separate Read and Write Models

A model that protects valid business changes also becomes responsible for every list, dashboard, and export shape. Queries retrieve unnecessary fields or repeatedly compute expensive summaries, while display requirements add derived fields to the authoritative write model. Each new view can then complicate unrelated business updates.

## Use when

- Business updates and query results have different structures, validation needs, or change pressures.
- Dashboards, aggregates, or derived fields create demonstrated read cost that a maintained projection can reduce.
- Several consumers need independent read shapes while the business write contract should remain stable.

## Avoid when

- A small CRUD application has similar read and write needs, and direct queries already satisfy its contracts.
- A separate response type or simpler query resolves the problem without maintained duplicate state.
- A proposed asynchronous view cannot satisfy a required consistency guarantee, and the design has no way to provide that guarantee.

## Tradeoffs

Separate operations and read shapes can clarify ownership without changing storage. Persisted projections additionally trade read work for write/update work, storage, synchronization, schema evolution, and repair. Several views may amplify each business change into several updates. Measure those costs rather than assuming every derived field should be materialized.

Two collections in one database still share resources. Separate storage may improve independent scaling, but adds operational and consistency costs. Neither arrangement automatically makes reservations atomic, eliminates contention, or guarantees read freshness.

Verify command invariants and query shapes independently. Where a projection exists, cover the accepted lag or read-after-write guarantee, a committed write followed by projection failure, repeat/repair behavior, and rebuild correctness. Use real adapter evidence for important persistence and concurrency guarantees; a fake-based projection test cannot establish them.

## Solution

Give commands and queries their own contracts. They can run in one service without event sourcing. A command names a business change, validates its preconditions, and changes authoritative state through an operation that preserves the required invariants. A query returns the fields its consumer needs without changing business state. Keep transport parsing and response formatting at the boundary; see [Explicit Operational Contracts](PRINCIPLE.md) and [Boundary Validated State](../boundary-validated-state/PRINCIPLE.md).

For example, a support-ticket command can close a ticket subject to its transition rules. A ticket-list query can return an ID, status, note preview, and whether a note exists. Those display fields need not become assignable fields of the ticket aggregate. A direct query can compute them until measured query cost justifies storing a projection.

When a stored projection is justified, define its ownership and update contract explicitly:

- **Write outcome:** which changes commit together, and when may the command report success? A transaction can protect changes within one transactional resource; a sequence of writes alone cannot. See [Transactional Unit of Work](../failures-are-observable-and-actionable/transactional-unit-of-work.md).
- **Read freshness:** may the view lag, and does the consumer require its own completed write to be visible? Choose a shared transaction, an authoritative read, or an explicit wait for the required version when that guarantee is needed. Expose source/version or freshness information when consumers need it to interpret results; a response timestamp alone does not establish that the latest change was projected.
- **Projection failure:** if the authoritative write commits and projection fails, preserve that distinction. Do not imply that the write was undone or retry the entire business operation blindly. Establish any required durable handoff, bounded retry, repeat safety, repair, and operational visibility from the concrete delivery requirement; see [Failures Are Observable and Actionable](../failures-are-observable-and-actionable/PRINCIPLE.md).
- **Projection evolution:** define how existing authoritative records reach a new view shape, whether rebuilds may run alongside queries, and how older updates are prevented from replacing newer projected state. Rebuild state from the selected source; do not resend external notifications while replaying projection calculations.

Projection calculations can be ordinary functions over explicit values, while acquisition, persistence, scheduling, and publication remain application effects. See [Functional Core and Imperative Shell](../refactoring-simplifies-the-whole-workflow/functional-core-and-imperative-shell.md). Event-sourced history can supply those values, but current authoritative records can supply them too.

## Example

A stale ticket list can still show an open ticket after a close command succeeds. Validate another close against authoritative state. A projection can be a query over the same database.

```text
Close-ticket command -> invariant-preserving write -> authoritative ticket
                                                        |
                                              optional projection
                                                        |
Ticket-list query -------------------------> purpose-built read view
```

```python
def ticket_summary(ticket):
    return {"id": ticket.id, "has_note": bool(ticket.note)}

def close_ticket(ticket):
    ticket.close()  # Check transition rules on the authoritative ticket.
```

## Principle

[Explicit Operational Contracts](PRINCIPLE.md)
