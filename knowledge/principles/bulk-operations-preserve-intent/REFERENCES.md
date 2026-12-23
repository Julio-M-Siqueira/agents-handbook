# References for Bulk Operations Preserve Intent

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## What actually reduces work?

**[Nested Loops Aren’t the Problem. This Is.](https://www.youtube.com/watch?v=095HrcWwHLI)** · 2026-06-12 · [1:00–4:32](https://www.youtube.com/watch?v=095HrcWwHLI&t=60s) · [4:32–12:44](https://www.youtube.com/watch?v=095HrcWwHLI&t=272s) · [14:00–15:08](https://www.youtube.com/watch?v=095HrcWwHLI&t=840s)

Scanning every order for each customer is a manual join. Grouping once changes the work performed. Naming the filtering, discount and reporting stages improves readability even if loops remain. Check customers without matching orders before claiming equivalence. The review recorded no benchmark.

## Representation changes can change meaning

**[Working with Large Data Sets Made Easy: Understanding Pandas Data Types](https://www.youtube.com/watch?v=uVy23GEehpc)** · 2023-03-17 · [3:29–9:27](https://www.youtube.com/watch?v=uVy23GEehpc&t=209s) · [11:12–15:49](https://www.youtube.com/watch?v=uVy23GEehpc&t=672s)

A metadata row distorts inferred column types. Repeated categories can save memory, while high-cardinality identifiers may cost more. Preserve meaningful identifiers and missing values, and measure on the target dataset before changing types.
