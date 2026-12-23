# Publication preconditions

Reject an invalid document before invoking a publisher with external effects.

```python
class InvalidDocument(ValueError):
    pass


def publish(document: Document, publisher: Publisher) -> Publication:
    if not document.title:
        raise InvalidDocument("Document title is required")
    return publisher.publish(document)
```

A missing title raises before the publisher is called. A valid request returns the publication itself. Returning `None` for both invalid input and an unavailable publisher would leave callers unable to choose a recovery action.

## Principle

[Explicit Operational Contracts](PRINCIPLE.md)
