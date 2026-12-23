# References for Explicit Operational Contracts

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## How much should an adapter own?

**[Let's Take The Adapter Design Pattern To The Next Level](https://www.youtube.com/watch?v=fsB8_79zI_A)** · 2022-05-13 · [15:18–22:20](https://www.youtube.com/watch?v=fsB8_79zI_A&t=918s)

A single callable can adapt an operation when the only mismatch is its interface.

**[How to Stop Third-Party APIs From Ruining Your Code](https://www.youtube.com/watch?v=vskwNNdnqMc)** · 2026-09-04 · [4:45–7:42](https://www.youtube.com/watch?v=vskwNNdnqMc&t=285s) · [9:54–10:00](https://www.youtube.com/watch?v=vskwNNdnqMc&t=594s) · [10:35–10:45](https://www.youtube.com/watch?v=vskwNNdnqMc&t=635s)

The later facade example also translates provider data, errors and vocabulary. A caller needs to distinguish a declined payment from a timeout with an uncertain outcome.

## Hidden costs and effects

**[7 Python Features That Make Your Code Worse](https://www.youtube.com/watch?v=RHCyTWaRZSk)** · 2026-10-16 · [0:00–1:42](https://www.youtube.com/watch?v=RHCyTWaRZSk&t=0s) · [5:11–8:57](https://www.youtube.com/watch?v=RHCyTWaRZSk&t=311s) · [9:04–12:40](https://www.youtube.com/watch?v=RHCyTWaRZSk&t=544s)

Expensive attributes, decorator order and cache freshness affect caller expectations. The blocking event-loop bridge was an intermediate design. Acquiring asynchronous inputs outside synchronous policy makes those effects visible.

**[Functional Programming Will Make You a Better Python Developer](https://www.youtube.com/watch?v=bcdZlYPn3BA)** · 2026-11-13 · [3:32–5:03](https://www.youtube.com/watch?v=bcdZlYPn3BA&t=212s)

A calculation with explicit inputs and outputs can leave caller-visible state unchanged while the surrounding operation still owns I/O.

## Command success, query freshness and replay

**[Stop Using the Same Model for Reads and Writes](https://www.youtube.com/watch?v=Spp-uzXzzdE)** · 2026-02-13 · [5:29–6:34](https://www.youtube.com/watch?v=Spp-uzXzzdE&t=329s) · [13:22–13:57](https://www.youtube.com/watch?v=Spp-uzXzzdE&t=802s) · [18:17–18:48](https://www.youtube.com/watch?v=Spp-uzXzzdE&t=1097s) · [20:10–21:43](https://www.youtube.com/watch?v=Spp-uzXzzdE&t=1210s)

Commands and queries can share infrastructure. The synchronous demonstration leaves projection failures unresolved. A successful write can precede a fresh read. The prior review used the transcript and did not independently run the database implementation.

**[Stop Overwriting State And Use Event Sourcing Instead](https://www.youtube.com/watch?v=t-LC1dWLpNs)** · 2025-11-21 · [22:30–24:20](https://www.youtube.com/watch?v=t-LC1dWLpNs&t=1350s)

Event history introduces schema evolution and replay costs. Rebuilding state must avoid sending external effects a second time.
