# References for Composition Defines Variation

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## Shared categories and interchangeable behavior

**[This Design Pattern Replaces an Entire Class Hierarchy](https://www.youtube.com/watch?v=IdwdqdywNOM)** · 2026-09-18 · [2:33–9:43](https://www.youtube.com/watch?v=IdwdqdywNOM&t=153s) · [5:37–9:43](https://www.youtube.com/watch?v=IdwdqdywNOM&t=337s) · [10:00–12:09](https://www.youtube.com/watch?v=IdwdqdywNOM&t=600s) · [12:44–13:55](https://www.youtube.com/watch?v=IdwdqdywNOM&t=764s) · [14:18–15:03](https://www.youtube.com/watch?v=IdwdqdywNOM&t=858s)

Compare the author’s [type definition](https://github.com/ArjanCodes/examples/blob/ab66e16c6379227b604c15ccb8e4fbcd9df3862d/2026/type/03_type_object.py) with the [pricing composition](https://github.com/ArjanCodes/examples/blob/ab66e16c6379227b604c15ccb8e4fbcd9df3862d/2026/type/04_pricing_composition.py) at the same revision.

The first review emphasized pricing. The broader lesson separates a category label, a shared definition with data and rules, and an algorithm that varies. The storage discussion covers where definitions live. Pricing shows how an injected strategy can coexist with a type object.

**[The Strategy Pattern: Write BETTER PYTHON CODE Part 3](https://www.youtube.com/watch?v=WQ8bNdxREHU)** · 2021-02-05 · [11:00–14:50](https://www.youtube.com/watch?v=WQ8bNdxREHU&t=660s)

The earlier Strategy example illustrates replacing behavior. A class per category can be excessive when only the data changes.

## Who owns the interface?

**[Protocol Or ABC In Python — When to Use Which One?](https://www.youtube.com/watch?v=xvb5hGLoK0A)** · 2021-10-29 · [20:31–22:42](https://www.youtube.com/watch?v=xvb5hGLoK0A&t=1231s)

A consumer can describe the small capability it needs with a protocol. An owned implementation family may benefit from a nominal base with shared construction rules.

**[I Designed a Python SDK That Relies on… Deep Inheritance?!](https://www.youtube.com/watch?v=Ov8JsEnNLCM)** · 2025-07-11 · [15:01–18:53](https://www.youtube.com/watch?v=Ov8JsEnNLCM&t=901s)

The SDK’s uniform CRUD resources illustrate justified inheritance. The shared client coupling is a separate tradeoff.

**[You Think This Is Good OOP… It’s Not](https://www.youtube.com/watch?v=RqcEK7sWesQ)** · 2026-08-28 · [10:45–12:20](https://www.youtube.com/watch?v=RqcEK7sWesQ&t=645s) · [15:20–18:45](https://www.youtube.com/watch?v=RqcEK7sWesQ&t=920s)

Unrelated importers illustrate the other case. A common base adds little when each consumer needs only a narrow capability.

## Policy pipelines and registries

**[Don't Use Boolean Flags in Python, Use Policies Instead](https://www.youtube.com/watch?v=wYeDGkdMi3g)** · 2026-04-24 · [6:00–6:47](https://www.youtube.com/watch?v=wYeDGkdMi3g&t=360s) · [6:47–10:32](https://www.youtube.com/watch?v=wYeDGkdMi3g&t=407s) · [11:15–11:33](https://www.youtube.com/watch?v=wYeDGkdMi3g&t=675s)

One strategy selects an algorithm. Several policies can transform the same request in order. The handbook’s check-only loop is a narrower variant. A transformation loop must pass each returned value forward. Configured names introduce a separate selection step.

**[Why the Plugin Architecture Gives You CRAZY Flexibility](https://www.youtube.com/watch?v=iCE1bDoit9Q)** · 2021-09-17 · [3:01–12:30](https://www.youtube.com/watch?v=iCE1bDoit9Q&t=181s) · [12:30–21:32](https://www.youtube.com/watch?v=iCE1bDoit9Q&t=750s)

A static name-to-constructor map can handle known choices. Loading plugins adds executable imports, registration order and compatibility concerns. The handbook review also caught a lookup handler that mislabeled a constructor’s own KeyError as an unknown key.

## State and dispatch

**[The State Pattern in Python (Real Examples)](https://www.youtube.com/watch?v=5OzLrbk82zY)** · 2023-12-01 · [1:10–8:45](https://www.youtube.com/watch?v=5OzLrbk82zY&t=70s)

The earlier example gives each state a class, useful when state-local data or behavior is substantial.

**[The State Pattern Done the Pythonic Way](https://www.youtube.com/watch?v=OeirQdzYdnc)** · 2026-04-10 · [4:00–5:17](https://www.youtube.com/watch?v=OeirQdzYdnc&t=240s) · [25:30–25:52](https://www.youtube.com/watch?v=OeirQdzYdnc&t=1530s)

The later treatment favors an explicit transition table for ordinary transition rules. Listing an action in a table provides no atomicity guarantee.

**[The Visitor Pattern in Python (And Better Alternatives)](https://www.youtube.com/watch?v=45MgUX_ih0s)** · 2026-10-23 · [6:24–7:18](https://www.youtube.com/watch?v=45MgUX_ih0s&t=384s) · [9:45–11:35](https://www.youtube.com/watch?v=45MgUX_ih0s&t=585s)

Visitor and its alternatives turn on which dimension grows independently, the model types or the operations applied to them.

## Subscription and delivery

**[Observer Pattern Tutorial: I NEVER Knew Events Were THIS Powerful](https://www.youtube.com/watch?v=oNalXg67XEE)** · 2021-02-19 · [4:31–7:36](https://www.youtube.com/watch?v=oNalXg67XEE&t=271s) · [11:01–13:45](https://www.youtube.com/watch?v=oNalXg67XEE&t=661s)

Observer separates a publisher from concrete subscribers. A synchronous invocation still shares the caller’s execution path.

**[Your REST API Needs Webhooks](https://www.youtube.com/watch?v=yc-gp3PFHEI)** · 2026-05-29 · [16:00–16:58](https://www.youtube.com/watch?v=yc-gp3PFHEI&t=960s)

The webhooks follow-up explicitly acknowledges latency and failure coupling. Subscription alone gives no durable delivery guarantee.
