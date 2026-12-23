# Transactional Unit of Work

A business operation changes several repositories or records. If one write fails after another succeeds, the system exposes partial state and callers cannot tell what committed.

## Use when

- One use case must update multiple records atomically.
- Several repositories must share a transaction or persistence session.
- Tests need to prove that failure cannot commit partial work.

## Avoid when

- The operation performs one independent write with an already-clear transaction.
- The resources cannot participate in one transaction; use an explicit distributed workflow, compensation, or outbox instead.
- A repository abstraction would only duplicate the underlying persistence API without protecting a domain contract.

## Tradeoffs

The pattern introduces repository and lifecycle boundaries. It is valuable for atomic business operations, but creates needless indirection for simple persistence. Query-heavy reads may use a separate direct read model.

## Solution

Provide repositories through a unit of work that owns one transaction. Enter it before loading or changing state, commit once after all invariants hold, and roll back when the scope exits without a successful commit.

The unit of work contract should make commit, rollback, and repository lifetime explicit. Preserve the original error when rollback follows a failure.

Resource ownership is distinct from computation: domain operations remain explicit inside the scope. Do not put substantial calculation in `__enter__`, `__exit__`, or a generic preparation method merely to share orchestration. A sequential computation without a transaction or resource lifetime does not need this abstraction.

An in-memory snapshot or undo stack restores selected local state; it cannot unsend a notification or undo a remote request. Choose snapshots, commands, transactions, or compensation from the required state/effect contract rather than treating them as interchangeable rollback mechanisms.

Resource closure and transaction completion are distinct obligations. For example, Python's SQLite connection context manager manages transaction commit/rollback but does not close the connection; use its documented lifetime contract rather than infer cleanup from the presence of `with`.

## Example

Exercise `place_order` with a reservation that succeeds and an order write that fails. In a fresh transaction, use the repositories' public queries to verify that stock is unchanged and no order exists. This requires both repositories to share the same rollback boundary.

```python
def place_order(command: PlaceOrder, uow: UnitOfWork) -> None:
    with uow:
        product = uow.products.get(command.product_id)
        product.reserve(command.quantity)
        uow.orders.add(Order.from_command(command))
        uow.commit()
```

## Principle

[Failures Are Observable and Actionable](PRINCIPLE.md)
