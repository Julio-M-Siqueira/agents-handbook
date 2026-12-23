# Stale fallback

Compare silently training on old data with failing the current run.

## Incorrect fallback

```python
# A failed current build becomes an apparently successful older result.
def run_experiment(source):
    try:
        dataset = build_dataset(source)
    except Exception:
        dataset = load_latest_successful_dataset()
    return train(dataset)
```

## Preserve the requested run

```python
def run_experiment(source):
    dataset = build_dataset(source)
    return train(dataset)
```

When the caller can fix a missing input, translate just that failure and keep its cause. Include only safe identifiers in the message.

```python
try:
    store.read(dataset_uri)
except FileNotFoundError as error:
    raise DatasetInputError(
        f"Required dataset {dataset_uri} is missing; publish it before running this job"
    ) from error
```

## Principle

[Failures Are Observable and Actionable](PRINCIPLE.md)
