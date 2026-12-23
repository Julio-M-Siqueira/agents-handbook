# References for Boundary Validated State

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## When absence carries meaning

**[Stop Checking for None Everywhere](https://www.youtube.com/watch?v=h8ZwhU3PpVw)** · 2026-07-10 · [2:56–4:04](https://www.youtube.com/watch?v=h8ZwhU3PpVw&t=176s) · [4:07–10:21](https://www.youtube.com/watch?v=h8ZwhU3PpVw&t=247s) · [10:26–12:57](https://www.youtube.com/watch?v=h8ZwhU3PpVw&t=626s) · [15:56–16:34](https://www.youtube.com/watch?v=h8ZwhU3PpVw&t=956s) · [16:37–17:55](https://www.youtube.com/watch?v=h8ZwhU3PpVw&t=997s) · [17:55–18:33](https://www.youtube.com/watch?v=h8ZwhU3PpVw&t=1075s)

A missing collection can mean no items, a missing dependency can prevent execution, and a missing update field can mean “keep the current value.” The separate segments distinguish these cases, staged initialization, sentinels and result variants. The last segment favors exceptions for invalid required input in Python.

**[Monadic Error Handling in Python — Write Better Python Code Part 7B](https://www.youtube.com/watch?v=J-HWmoTKhC8)** · 2021-04-02 · [3:36–6:18](https://www.youtube.com/watch?v=J-HWmoTKhC8&t=216s) · [11:32–12:15](https://www.youtube.com/watch?v=J-HWmoTKhC8&t=692s)

The earlier exploration of result containers is useful when callers branch on distinct outcomes. The later guidance above narrows when to introduce that machinery.

## Validating a query without widening every dependency

**[Too Many Parameters? Use This Pattern](https://www.youtube.com/watch?v=43sDzyanzR0)** · 2026-06-26 · [5:00–6:04](https://www.youtube.com/watch?v=43sDzyanzR0&t=300s) · [8:00–10:00](https://www.youtube.com/watch?v=43sDzyanzR0&t=480s)

The query owns checks shared by its consumers. A scalar helper that reads one field can still accept just that field.

**[Too Many Function Arguments? Use This Pattern](https://www.youtube.com/watch?v=UG5jbLReDiM)** · 2025-10-31 · [9:36–11:33](https://www.youtube.com/watch?v=UG5jbLReDiM&t=576s) · [16:17–19:16](https://www.youtube.com/watch?v=UG5jbLReDiM&t=977s) · [18:55–19:00](https://www.youtube.com/watch?v=UG5jbLReDiM&t=1135s)

A context object groups runtime collaborators. The coupling warning explains why a cohesive query and a bag of services warrant different treatment.

## Value records and stateful objects

**[Make Invalid States Impossible in Python](https://www.youtube.com/watch?v=CWYwz3iV1g0)** · 2026-03-13 · [3:41–3:44](https://www.youtube.com/watch?v=CWYwz3iV1g0&t=221s) · [12:02–13:33](https://www.youtube.com/watch?v=CWYwz3iV1g0&t=722s)

Construction can exclude invalid values. Freezing a record helps preserve a checked invariant but performs no validation itself.

**[Why Dataclasses Disappear in Real Python Applications](https://www.youtube.com/watch?v=NRIgLNzmnYY)** · 2025-06-27 · [12:00–14:10](https://www.youtube.com/watch?v=NRIgLNzmnYY&t=720s)

The earlier advice emphasized framework models in small CRUD applications and dataclasses for prototypes.

**[7 Python Features That Make Your Code Worse](https://www.youtube.com/watch?v=RHCyTWaRZSk)** · 2026-10-16 · [2:20–4:18](https://www.youtube.com/watch?v=RHCyTWaRZSk&t=140s)

The author revisits dataclass overuse. The more useful distinction is whether an object records a value, event or setting, or owns changing business rules.

**[Functional Programming Will Make You a Better Python Developer](https://www.youtube.com/watch?v=bcdZlYPn3BA)** · 2026-11-13 · [5:04–7:41](https://www.youtube.com/watch?v=bcdZlYPn3BA&t=304s)

Successive immutable records make it clear which stage has finished. Their nested contents still need stable values or explicit ownership.
