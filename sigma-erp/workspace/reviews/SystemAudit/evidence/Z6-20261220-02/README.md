# Z6-20261220-02 — phase six execution follow-up

Date: 2026-12-21

## Scope

This round completed the repeatable local build checks, hosted public cold-start samples, and the first automated regression triage for phase six. It did not modify a hosted database, deployment setting, or application behavior.

## Evidence

| Area | Evidence | Result |
| --- | --- | --- |
| Backend Release build | [backend-build.txt](backend-build.txt) | Pass, 0 errors, 17 warnings |
| Angular hosted build | [frontend-build.txt](frontend-build.txt) | Pass, bundle and component budget warnings |
| Angular lint | [frontend-lint.txt](frontend-lint.txt), [frontend-lint-8gb.txt](frontend-lint-8gb.txt) | Blocked by Node heap exhaustion at 4 GB and 8 GB, no lint verdict |
| Platform tests | [backend-platform-tests-rerun.txt](backend-platform-tests-rerun.txt) | Pass, 226/226 after registering `SubscriptionAccessClient` in the test container |
| Branch access tests | [backend-branch-tests.txt](backend-branch-tests.txt) | Interrupted during a long historical suite after repeatable fixture/query failures. It is not a pass result |
| Hosted first request and idle samples | [cold-start-timings.json](cold-start-timings.json) | 15/15 public root checks returned HTTP 200 |

## Cold-start observations

Three rounds were collected with a 35-second quiet interval between rounds two and three. The first round ranged from 720 ms to 4,479 ms. Later rounds ranged from 414 ms to 946 ms. These are public root probes, so they do not prove authenticated dashboard performance or an IIS recycle. No 503 occurred in this sample.

## Build and test findings

- Backend Release build completed with zero errors. Existing warnings include four package vulnerability warnings, member hiding warnings, and nullable-reference warnings. They remain triage items before Production.
- Angular hosted build completed. The initial bundle was 5.01 MB against a 2.00 MB budget, and six component styles exceeded their budgets.
- Angular lint exhausted Node memory even after increasing the heap to 8 GB. The lint command needs a smaller project scope or a CI runner with more memory before it can be accepted as a quality gate.
- Platform tests passed 226 of 226 after correcting the test container registration. Branch-access output still contains repeatable test-fixture and InMemory translation failures. It remains open until the suite is rerun with its supported SQL fixture or the test setup is corrected.

## Backup and restore status carried forward

- Security and Subscription copy-only backup files were created successfully on the provider's backup volume.
- Operations backup could not be created because the provider path returned OS error 3.
- `RESTORE HEADERONLY` failed because the hosting login lacks `CREATE DATABASE` permission in `master`. There is no recorded result for `RESTORE VERIFYONLY` or an actual restore.
- No restore claim is made. Provider-assisted restore verification remains open for all three databases.

## Decision

This readiness sample does not close the 32-report phase. The release is **not Production-approved**. Open gates are provider SSL for sites 74 and 75, provider-assisted backup/restore verification, lint capacity, the unresolved automated regression findings, physical printer/device evidence, and independent financial/external approval.
