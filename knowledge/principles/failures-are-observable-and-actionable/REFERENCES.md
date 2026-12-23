# References for Failures Are Observable and Actionable

Reading notes from the handbook’s 2026-11-14 review of Arjan Egges’s ArjanCodes videos. Dates indicate publication. Segment links use the recorded transcript timings.

## When recovery hides the result

**[Exception Handling Tips in Python — Write Better Python Code Part 7](https://www.youtube.com/watch?v=ZsvftkbbrR0)** · 2021-03-26

The original exception tutorial is background for the author’s correction below. Its fallback can make failure look like an empty successful query.

**[Monadic Error Handling in Python — Write Better Python Code Part 7B](https://www.youtube.com/watch?v=J-HWmoTKhC8)** · 2021-04-02 · [1:31–1:54](https://www.youtube.com/watch?v=J-HWmoTKhC8&t=91s) · [2:27–3:32](https://www.youtube.com/watch?v=J-HWmoTKhC8&t=147s)

The follow-up corrects broad exception handling that returned an empty list and the earlier SQL interpolation example.

**[Fail Fast: The Most Misunderstood Software Principle](https://www.youtube.com/watch?v=YA0Wq1rcs6U)** · 2024-08-30 · [2:55–3:25](https://www.youtube.com/watch?v=YA0Wq1rcs6U&t=175s) · [6:10–7:05](https://www.youtube.com/watch?v=YA0Wq1rcs6U&t=370s)

Inventing a successful value can hide an unrecoverable failure from the next stage.

**[Retry Pattern: The Secret to Resilient Python Code](https://www.youtube.com/watch?v=43vH_lnM7x0)** · 2025-12-19 · [21:43–23:06](https://www.youtube.com/watch?v=43vH_lnM7x0&t=1303s)

Retrying requires a temporary failure and an operation safe to repeat. A remote timeout can leave the original outcome unknown.

**[7 Python Features That Make Your Code Worse](https://www.youtube.com/watch?v=RHCyTWaRZSk)** · 2026-10-16 · [5:11–8:57](https://www.youtube.com/watch?v=RHCyTWaRZSk&t=311s)

The order of wrappers matters when a retry repeats work inside a transaction or audit boundary.

## Commit, cleanup and compensation

**[The Unit of Work Design Pattern Explained](https://www.youtube.com/watch?v=HX6vkP-QD7U)** · 2024-05-10 · [1:02–3:24](https://www.youtube.com/watch?v=HX6vkP-QD7U&t=62s)

The unit of work coordinates repositories around one explicit commit. The example assumes a shared transactional resource.

**[Deep Dive Into the Repository Design Pattern in Python](https://www.youtube.com/watch?v=9ymRLDfnDKg)** · 2024-01-26 · [9:34–11:37](https://www.youtube.com/watch?v=9ymRLDfnDKg&t=574s)

Repository boilerplate and restrictive queries can outweigh the benefit for a simple operation. The reassessment expanded the timestamp range to include these limits.

**[Real-Life Case of the Command Design Pattern](https://www.youtube.com/watch?v=FM71_a3txTo)** · 2021-11-12 · [24:00–25:36](https://www.youtube.com/watch?v=FM71_a3txTo&t=1440s)

The initial command example attempts undo and prints the execution error. Compensation can itself fail, leaving both outcomes relevant to the caller.

**[How To Make The Command Pattern More Flexible With One Simple Change](https://www.youtube.com/watch?v=rGu33Tk0tCM)** · 2021-11-19 · [11:21–12:00](https://www.youtube.com/watch?v=rGu33Tk0tCM&t=681s)

The follow-up moves the recovery decision to the caller. Preserve the execution failure even when reporting incomplete compensation.

**[The Memento Pattern: Saving State Without Breaking Encapsulation](https://www.youtube.com/watch?v=ZXAt8AP3DnY)** · 2026-10-09 · [13:12–14:43](https://www.youtube.com/watch?v=ZXAt8AP3DnY&t=792s)

A memento restores selected local state. It cannot retract a message or reverse a remote operation.

## Transaction lifetime in Python

The [Python SQLite connection context manager documentation](https://docs.python.org/3/library/sqlite3.html#how-to-use-the-connection-context-manager) distinguishes committing or rolling back a transaction from closing the connection. The latter needs its own lifetime management.
