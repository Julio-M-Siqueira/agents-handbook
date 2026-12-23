# Point in time availability

Exclude a candle before its close is published, even when its index precedes the decision.

The candle opens at 09:30 and closes at 09:35. Its close reaches the feed two seconds later. All times use the same session and time zone.

```python
from datetime import time

opened = time(9, 30)
available = time(9, 35, 2)
decision = time(9, 35)

assert opened <= decision        # Index-only filtering would include the close.
assert decision < available
assert available <= time(9, 35, 2)
```

The last assertion assumes publication precedes a decision with the same timestamp. If order is unknown, use a sequence number or a stricter cutoff. Apply this rule to each revision independently.

## Principle

[Decisions Use Available Information](PRINCIPLE.md)
