# Focused Test Matrix

Tests cover only the happy path or rely on a broad end-to-end suite to reveal a local contract regression.

## Use when

- A refactor changes contracts, validation, error handling, or data transformations.
- A refactor preserves external behavior while promising a simpler internal workflow.
- A bug fix has a reproducible failure mode.
- A public operation has several meaningful outcomes.

## Avoid when

- The behavior is already fully covered by a stable, narrow test that directly asserts the same contract.
- The matrix would merely duplicate framework behavior with no application assertion.

## Tradeoffs

Requires identifying behavior explicitly, but makes tests a compact specification and shortens debugging feedback.

## Solution

List the contract cases first, then add the smallest focused tests that prove each meaningful branch. Use a wider quality gate as confirmation rather than the only evidence.

Before flattening nested conditions into guards or a rule list, identify combinations whose meaning depends on precedence and applicability. Include boundary cases and combinations of exemptions, roles, regions, discounts, and validation, as relevant to the actual contract. Equal coverage percentages and passing tests do not prove equivalent decisions.

For structural refactors, add architectural acceptance evidence alongside behavioral equivalence. For example, observe configuration and storage boundaries to show an unnecessary reload or write/read handoff is gone, exercise required artifact consumers, and verify stage ordering and failure cleanup. Review the responsibility/data-flow trace to confirm computation is explicit. Check the promised improvement without coupling tests to private helper names or file layout; existing tests may already cover some cases.

When easier extension is the promised improvement, actually exercise a representative new implementation through the unchanged consumer. New files or fewer imports alone do not prove that the extension boundary works. Characterization tests document existing behavior; the intended requirements still need agreement when existing code and desired behavior differ.

## Example

An explicit zero must fail even though the missing value defaults to three. Pair the rejection tests with a positive assertion for one to catch an accidental `<= 1` check.

```text
Case                 Expected result
valid input          successful domain result
invalid input        explicit validation failure
dependency failure   translated or propagated contract error
boundary value       documented edge behavior
```

```python
@pytest.mark.parametrize("attempts", ["0", "-1"])
def test_rejects_non_positive_attempts(attempts: str) -> None:
    with pytest.raises(ValueError, match="at least 1"):
        load_retry_settings({"RETRY_ATTEMPTS": attempts})


def test_uses_default_attempts() -> None:
    assert load_retry_settings({}).attempts == 3
```

The single zero case below is subsumed by the parameterized test above. Keep one version in a test suite.

```python
def test_rejects_zero_retry_attempts() -> None:
    with pytest.raises(ValueError, match="at least 1"):
        load_retry_settings({"RETRY_ATTEMPTS": "0"})
```

## Principle

[Verification Is Part of the Change](PRINCIPLE.md)
