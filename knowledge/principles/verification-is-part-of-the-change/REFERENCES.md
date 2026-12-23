# References for Verification Is Part of the Change

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## Why equal coverage missed a regression

**[From Spaghetti Code to Clean Python](https://www.youtube.com/watch?v=mH7e7fs9gaE)** · 2025-12-12

The original simplification is useful alongside the later correction. A flatter rule list can change which conditions take precedence.

**[I Made a Classic Refactoring Mistake](https://www.youtube.com/watch?v=b6RnBKvQ40o)** · 2026-01-02 · [1:00–4:19](https://www.youtube.com/watch?v=b6RnBKvQ40o&t=60s) · [10:43–12:05](https://www.youtube.com/watch?v=b6RnBKvQ40o&t=643s)

The author identified changed behavior for combined premium and admin roles, EU negative-item validation and discounted nontrial bulk approval. These are reported counterexamples from the correction. The handbook review did not independently rerun those cases.

## Choosing evidence for the change

**[How to Tell If Your Code Is Actually Production-Ready](https://www.youtube.com/watch?v=GMBiCMsEsq8)** · 2025-12-26 · [0:38–0:45](https://www.youtube.com/watch?v=GMBiCMsEsq8&t=38s) · [18:12–22:27](https://www.youtube.com/watch?v=GMBiCMsEsq8&t=1092s)

Readiness depends on the affected contract. A change to deployment, configuration or monitoring can require evidence beyond unit tests.

**[7 Things AI Coding Agents Get Wrong (Because You Let Them)](https://www.youtube.com/watch?v=oFtTodDCbkE)** · 2026-11-06 · [3:21–7:35](https://www.youtube.com/watch?v=oFtTodDCbkE&t=201s) · [10:44–12:59](https://www.youtube.com/watch?v=oFtTodDCbkE&t=644s)

Derive checks from the intended behavior. A passing test that merely restates the implementation can miss a requirement shared by several callers.
