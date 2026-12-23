# Bulk Transformation Pipeline

A collection transformation is implemented as a loop that interleaves filtering, mapping, aggregation, and mutable accumulation.

## Use when

- The same transformation applies independently to many values.
- The volume is material or the loop obscures the data rules.
- The underlying collection API supports bulk operations.

## Avoid when

- The next item depends on prior mutable state.
- The loop performs required external effects.
- Bulk syntax would hide essential domain sequencing.

## Tradeoffs

Requires care with nulls, ordering, and grouping, but makes data semantics visible and often improves performance.

## Solution

Represent the work as a sequence of bulk stages: select relevant data, transform values, group or aggregate, then return a named result.

Pass results directly between consecutive in-process stages where contracts and memory constraints permit. Keep required publication, provenance, restart checkpoints, and cross-process handoffs explicit, with their consumers identified. Existing path-based APIs alone do not justify a write/reload; migrate affected producers and consumers when that handoff is unnecessary.

## Example

With pandas, groupby drops missing keys by default. If the contract includes an unknown-customer group, use `groupby("customer_id", dropna=False)`. Check ordering and null amounts independently.

```python
def total_by_customer(orders: DataFrame) -> Series:
    paid_orders = orders.loc[orders["status"].eq("paid")]
    return paid_orders.groupby("customer_id")["amount"].sum()
```

```python
# Element-by-element accumulation
# totals = {}
# for order in orders:
#     if order.status == "paid":
#         totals[order.customer_id] = totals.get(order.customer_id, 0) + order.amount

paid = orders.loc[orders["status"].eq("paid")]
totals = paid.groupby("customer_id")["amount"].sum()
```

## Principle

[Bulk Operations Preserve Intent](PRINCIPLE.md)
