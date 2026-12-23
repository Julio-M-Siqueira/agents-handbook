# Ordered feature schema

Reject reordered features before positional inference despite a matching column count.

A positional predictor accepts two numbers in either order. Validate the ordered names before passing values to it.

```python
def predict(row, expected, model):
    if tuple(row) != expected:
        raise ValueError("Feature order differs from the model contract")
    return model(tuple(row.values()))

schema = ("price", "volume")
row = {"volume": 20, "price": 5}
assert set(row) == set(schema)  # A membership check misses the swap.
try:
    predict(row, schema, lambda values: values[0])
except ValueError:
    pass
else:
    raise AssertionError("Reordered input reached inference")
```

Here the contract rejects mismatches. If reordering is allowed, validate the complete schema and select values by the model’s ordered names. Check preprocessing version separately.

## Principle

[Serving Preserves the Model Contract](PRINCIPLE.md)
