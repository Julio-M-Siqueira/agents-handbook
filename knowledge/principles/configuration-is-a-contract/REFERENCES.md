# References for Configuration Is a Contract

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## Where supported settings become visible

**[Refactoring A Data Science Project Part 3 — Configuration Cleanup](https://www.youtube.com/watch?v=8fFqakxhW84)** · 2021-10-22 · [5:57–8:31](https://www.youtube.com/watch?v=8fFqakxhW84&t=357s) · [8:31–13:31](https://www.youtube.com/watch?v=8fFqakxhW84&t=511s)

Paths hidden in separate loaders make the main configuration incomplete. Passing input and label paths explicitly lets training and test loaders share a contract. The tutorial’s removal of assertions leaves the need for production input checks open.

**[NEVER Worry About Data Science Projects Configs Again](https://www.youtube.com/watch?v=tEsPyYnzt8s)** · 2021-12-24 · [2:10–3:40](https://www.youtube.com/watch?v=tEsPyYnzt8s&t=130s)

Scattered settings make supported values and ownership hard to discover. The handbook applies this to defaults, invalid combinations and normalization at the loading boundary.
