# References for Refactoring Simplifies the Whole Workflow

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## A pure decision inside an effectful workflow

**[Functional Programming Will Make You a Better Python Developer](https://www.youtube.com/watch?v=bcdZlYPn3BA)** · 2026-11-13 · [3:32–5:03](https://www.youtube.com/watch?v=bcdZlYPn3BA&t=212s) · [5:04–7:41](https://www.youtube.com/watch?v=bcdZlYPn3BA&t=304s) · [7:55–9:38](https://www.youtube.com/watch?v=bcdZlYPn3BA&t=475s) · [9:57–12:51](https://www.youtube.com/watch?v=bcdZlYPn3BA&t=597s) · [11:05](https://www.youtube.com/watch?v=bcdZlYPn3BA&t=665s)

Successive facts and decisions clarify the workflow. Copying large structures has a cost, and named intermediate values can be clearer than a composition operator. An injected predictor may still perform I/O. The shell obtains predictions, saves the decision and only then sends an alert. A failed alert can leave a saved decision.

## What counts as a complete refactor?

**[Nested Loops Aren’t the Problem. This Is.](https://www.youtube.com/watch?v=095HrcWwHLI)** · 2026-06-12 · [1:00–4:32](https://www.youtube.com/watch?v=095HrcWwHLI&t=60s) · [4:32–12:44](https://www.youtube.com/watch?v=095HrcWwHLI&t=272s)

Extracting a helper names a computation. Replacing repeated scans with one index changes its cost. These improvements need different verification.

**[7 Things AI Coding Agents Get Wrong (Because You Let Them)](https://www.youtube.com/watch?v=oFtTodDCbkE)** · 2026-11-06 · [3:21–7:35](https://www.youtube.com/watch?v=oFtTodDCbkE&t=201s) · [10:44–12:59](https://www.youtube.com/watch?v=oFtTodDCbkE&t=644s)

Scope a change around an observable capability and its consumers. A small patch can complete that capability, while a file-by-file reorganization can leave the original handoffs in place.

## What the code comparison established

The prior review compared the author’s [four teaching stages](https://github.com/ArjanCodes/examples/tree/0a1a2d9dc46925dbe328abcf23f4dfd9091e0594/2026/func). They differ in rounding and how they accumulate scores. Use them to study responsibility boundaries. They do not establish equivalent behavior across stages or a production fraud policy.
