# Decisions Use Available Information

A decision or historical simulation may depend only on information available at its decision time. Evaluation must preserve that information boundary through data preparation, feature construction, fitting, and model selection.

## Why

A correctly typed feature table can still expose future observations or revised history. Such leakage makes offline results optimistic without producing an engineering error.

## Recognition signals

- A join uses event time even though the source publishes later. A coarse bar’s close appears at its opening timestamp.
- Backfills, centered windows, shifts or resampling let a later observation change an earlier feature.
- Rebuilding with revised files, a current instrument universe or new adjustment factors changes what a historical decision could see.
- Changing held-out observations alters the scaler, imputer or features selected for training.
- A training label spans the evaluation boundary, or repeated model selection uses the same nominally held-out period.

## Use when

A feature, backtest, or training split depends on what was knowable at a particular time.

## Avoid when

Future observations are legitimate targets and descriptive retrospective analyses may use revised data. Neither should be presented as information available to a live decision. A suspicious operation such as `ffill` or `pct_change` is not itself proof of leakage.

## Tradeoffs

Tracking release times and revisions adds storage and alignment work. It makes historical results reproducible and exposes future information leaking into features.

## Solution

- Distinguish event time, publication/availability time, processing time, and the timestamp used as an index. A bar-open index does not make its eventual close available at the open.
- Align coarse and fine timeframes by when aggregates become available; trace aggregation, lagging, and alignment together.
- Fit scaling, imputation, encoding, and feature selection on the permitted training information within each evaluation split.
- Keep future-dependent labels separate from predictors and account for overlapping label horizons when choosing validation splits.
- Preserve the meaning of gaps, sessions, timezones, revisions, corporate actions, universe membership, and futures roll adjustments.
- Record research choices and data provenance so consumers can distinguish point-in-time data from retrospectively adjusted history.

## Examples

- [Point in time availability](point-in-time-availability.md) — Exclude a candle before its close is published, even when its index precedes the decision.

## Related

- [Serving Preserves the Model Contract](../serving-preserves-the-model-contract/PRINCIPLE.md)
- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
- [Focused Test Matrix](../verification-is-part-of-the-change/focused-test-matrix.md)
