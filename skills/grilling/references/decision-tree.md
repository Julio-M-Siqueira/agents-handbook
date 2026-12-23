# Decision tree

Show the full known tree in inline Mermaid before each round, on each retry and at final review. Use plain text only when Mermaid is unsupported. Keep stable question IDs and label each node with its state. Draw arrows from prerequisites to dependent choices.

- **Resolved** (green) shows the agreed outcome. Keep it visible unless the branch no longer applies.
- **Pending** (amber) identifies every ready question. Ask the entire frontier once per round.
- **Blocked** (gray) shows the missing prerequisites. Wait for those answers.

A clarification request or picker test leaves that choice open. Answer the clarification, highlight the retry in the full tree with a thicker amber border and a Retry label and immediately reopen a fresh picker for just that question before waiting. Preserve its ID, options and recommendation. Other pending questions stay visible with their original deadlines. This retry continues the same round.

Example during a clarification of Q2 while Q3 remains open.

```mermaid
flowchart TD
  Q1["Q1 Resolved - Support exports"] --> Q2["Q2 Pending - Retry - Choose format"]
  Q1 --> Q3["Q3 Pending - Choose retention"]
  Q2 --> Q4["Q4 Blocked by Q2 - Format options"]
  classDef resolved fill:#dcfce7,stroke:#15803d,color:#14532d
  classDef pending fill:#fef3c7,stroke:#d97706,color:#78350f
  classDef blocked fill:#e5e7eb,stroke:#6b7280,color:#374151
  class Q1 resolved
  class Q2,Q3 pending
  class Q4 blocked
  style Q2 stroke-width:4px
```
