# Verification Is Part of the Change

A change is not complete until the relevant automated and reviewable evidence shows that its contract still holds and its intended improvement has been achieved.

## Why

Code can look locally correct while violating integration behavior, error contracts, types, formatting, security expectations, or performance constraints. Focused verification converts those assumptions into evidence before the change reaches a wider audience.

## Recognition signals

- Tests cover successful inputs while defaults, boundary values, dependency failures or cleanup behavior changed.
- Coverage stays constant after reordering rules, but no case exercises two applicable rules with different outcomes.
- A test asserts a helper call while the public result, persisted artifact or downstream consumer remains unchecked.
- A refactor promises fewer reads or simpler extension, yet the old implementation would pass every new check.
- A passing local suite is cited for an integration path that was skipped, mocked or unavailable.

## Use when

A change affects behavior, a public contract, an operational handoff or an architectural promise.

## Avoid when

Avoid redundant tests when an existing check already proves the relevant behavior. Choose a narrower check for documentation and generated files.

## Tradeoffs

Focused tests isolate a failure quickly. Integration checks cost more to run and cover interactions that a local test cannot observe.

## Solution

- Documentation-only and mechanically generated changes may need narrower verification.
- An unavailable integration dependency can justify a documented partial verification result, not an unqualified completion claim.
- Exploratory work may defer full verification, but should label its conclusions as provisional.

- Choose checks that match the risk: unit tests for behavior, integration tests for boundaries, static checks for contracts, and targeted performance checks for bulk paths.
- Test both successful and failure behavior when a unit defines an error contract.
- Keep tests near the behavior they verify and make them readable as contract examples.
- Run the repository's standard quality gate before declaring a substantive change complete.
- For refactors, verify the target responsibilities and data flow as well as behavioral preservation. Passing old tests alone does not show that unnecessary loading, persistence, duplicated state, or hidden computation was removed.
- Confirm migration of affected callers, documentation, and automation. Explain retained complexity and distinguish incomplete implementation from incomplete verification; neither supports an unqualified completion claim.
- Treat a failed check as a finding to understand, not a result to suppress.
- For deployment-facing changes, include evidence for configuration loading, dependency failures, monitoring signals, and startup or rollback behavior when those concerns are part of the changed contract.

## Examples

- [Focused Test Matrix](focused-test-matrix.md) — Separate a missing retry setting from invalid counts and the smallest valid count.

## Related

- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
