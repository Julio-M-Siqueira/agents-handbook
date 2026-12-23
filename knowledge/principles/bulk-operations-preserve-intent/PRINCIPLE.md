# Bulk Operations Preserve Intent

When a transformation applies independently across a collection or dataset, express it with an operation over the collection rather than an element-by-element control loop.

## Why

Bulk operations reveal the transformation itself, reduce accidental state, and usually let the underlying runtime choose an efficient implementation. Row-by-row loops often obscure data semantics, introduce ordering bugs, and fail to scale.

## Recognition signals

- A row iterator filters records, transforms fields and updates a totals dictionary in one loop.
- Each input row triggers a full scan of another collection for a matching key.
- A proposed grouping or join changes the treatment of duplicate keys, missing values, ordering or numeric types.
- An iteration reads the previous result or performs a required external action. Its order may carry business meaning.

## Use when

Each output depends on a defined group or input value and the collection API can express the required semantics.

## Avoid when

Processing depends on previous state, requires ordered side effects or becomes harder to understand in bulk form.

## Tradeoffs

A bulk operation can reduce repeated scans but may allocate large intermediate collections. Measure memory and runtime on representative inputs.

## Solution

- Prefer declarative collection, query, array, or dataframe operations for independent transformations.
- Separate selection, transformation, and aggregation so each operation has a visible data contract.
- Use explicit grouping and ordering whenever a calculation depends on them.
- Measure before optimizing operations with dependencies between elements; do not force an unsuitable vectorized form.
- Distinguish algorithmic cost from presentation. An index, grouping, or join can remove repeated full scans; extracting a nested loop into a helper only names it. Preserve duplicate-key, missing-value, and ordering semantics when selecting an indexed or bulk representation.
- Keep per-item side effects at an explicit integration boundary, outside pure bulk transformations.

## Examples

- [Bulk Transformation Pipeline](bulk-transformation-pipeline.md) — Compare a loop with grouped totals and check what happens to missing customer IDs.

## Related

- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
- [Verification Is Part of the Change](../verification-is-part-of-the-change/PRINCIPLE.md)
