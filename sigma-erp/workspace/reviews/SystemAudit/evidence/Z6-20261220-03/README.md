# Z6-20261220-03 — regression fixture correction and rerun

Date: 2026-12-21

## Scope

This round corrected test-only fixture omissions and made the attachment history check compatible with the non-relational test provider. SQL Server production behavior remains the relational query path. No hosted database or deployment setting changed.

## Results

| Check | Evidence | Result |
| --- | --- | --- |
| Focused Branch Access regression | [branch-regression-rerun.txt](branch-regression-rerun.txt) | Pass, 71/71 |
| Detailed vehicle utilization | [vehicle-utilization-rerun.txt](vehicle-utilization-rerun.txt) | Pass, 14/14 |
| Backend Release rebuild | [backend-build-rerun.txt](backend-build-rerun.txt) | Pass, 0 errors, four package warnings |

The 71 focused cases cover the previously failing salesperson invoice, agreements, correction attachment, and detailed vehicle utilization classes. The prior failures were caused by missing `Currency.DecimalName`, missing branch-scope initialization in one fixture, and unsupported nested primitive-collection translation in the InMemory provider. The production relational path was preserved.

## Decision

The previously identified automated regression slice is closed for the corrected scope. Full Branch Access remains a separate broad-suite gate because it contains tests outside this slice and requires its supported SQL fixture for SQL-specific cases.
