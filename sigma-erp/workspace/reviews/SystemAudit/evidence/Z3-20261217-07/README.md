# Z3-20261217-07 · 17 December 2026

[Operations](../../PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-07) · [Tracker](../../QA_EXECUTION_TRACKER.md#wave-three-07) · [Data and demo steps](../../DATA_CORRECTION_REGISTER.md#trial-three-07) · [Findings](../../DEFECT_REGISTER.md#wave-three-07)

## O40 · Rehearsal and recovery

The owner confirmed the 24 old leases are random trial data and approved synthetic dates and amounts, preserving posted transactions. Used the hosted operations trial for tenant 1007. Explicit IDs are 30, 31, 32, 44–53, 57–61, 64–68 and 74. Checked active branch, ownership, live billing references, effective tax, receipt, deposit usage, journals, booking, overlapping rental and lease dates and dated vehicle events before writing. The assessment is scoped to this lease set. It does not certify other fleet or transportation records.

- Tested on session-local copies first. Stored DPAPI current-user snapshots of the scoped rows in 20 tables outside the repositories. Ran a serializable rollback rehearsal. The restore reader needed SQL bit handling and wider decimals for the original test values. Both failed attempts rolled back. The corrected rehearsal restored all selected data exactly. Identity sequences can have gaps from rolled-back inserts.
- Applied only after rechecking the snapshot. Independent reads confirmed the new state. Rehearsed the final discount adjustment and full restore, rolled back recovery, and verified the final encrypted snapshot from a new connection. An initial verifier comparison used the intermediate snapshot, detected Agreement drift and stopped. The final check explicitly compared the final snapshot. The private recovery script checks for changes before restoration. No backups, credentials or raw exports in Git.

## O41 · Scope and financial continuity

All leases now have one active rent charge, a valid period and branch 2. Contract IDs, automatic numbers, customers, the attachment link on 53 and the replacement record on 68 remain. Lease 68 now covers the driver change on 25 August. Lease 45 carries the original deposit of 100. Receipt 94, deposit 33, usage 6, receipt 104 and posted journals 223 and 236 were unchanged. Each journal has 100 on each side. Billing history shows one deposit receipt, zero held and zero rent collected. The trial history contains no new invoice, posting, approval or refund.

| Measurement | Initial | Final |
| --- | ---: | ---: |
| Open and overdue before 17 Dec | 24 | 0 |
| Nonpositive periods | 11 | 0 |
| Overlapping pairs within the set | 15 | 0 |
| Contracts with exactly one selected rent | 0 | 24 |
| Closed with one collection each | 0 | 23 |
| Current contracts on 17 Dec | 0 | 1 |

The first pass reconciled stored totals but exposed a 0.01 per-period VAT difference on 31. Using an approved synthetic discount of 20 instead of 25 changed its total from 918.75 to 924.00. Per-period rounding remains a [separate observation](../../DEFECT_REGISTER.md#wave-three-07). The application tax algorithm was untouched.

## O42 · Read and invoice reconciliation

An isolated .NET read probe used the existing service implementations against the hosted trial with synthetic branch snapshots and a rolled-back read transaction. The first probe attempted an unavailable AutoMapper detail projection. Replaced this with the actual DetailAsync path. Branch 2 returned 24 rows, including one open agreement. Five pages of five or fewer IDs matched the ordered basic export source. All detail totals matched the complete schedule individually. Branch 20 returned zero list rows, neither sampled detail and zero invoice candidates. No permission modifications.

| As of | Contracts | Periods | Net | VAT | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| 17 Dec 2026 | 23 | 35 | 39100.00 | 1955.00 | 41055.00 |
| 3 Feb 2027 | 24 | 38 | 43800.00 | 2190.00 | 45990.00 |

## O43 · Hosted trial account

Site 75 served the application shell. An initial unauthenticated HTTP check on site 74 timed out at 12 seconds and a longer retry returned 401. HTTPS was unavailable on 74. Two HTTPS sign-ins on site 81 returned 503 during subscription verification. Site 10 then responded to its root request. The next login returned 200. No timeout setting was changed. The sequence does not establish the cause.

Used the previously authorized trial token on site 74 for GET requests only. The filtered LeaseAgreement list returned 24 of 24, one open and no missing customer, plate or branch labels. Both detail requests returned 200 with one charge each. Agreement 50 showed 4935.00 and 45 showed 656.25. Invoice/LeaseCandidates returned 35 matching periods totalling 41055.00. This checks the currently installed service. No application deployment or interactive browser session was performed.

## O44 · Regression

- Backend c366a743. Scoped dotnet test on SiGma.BranchAccess.Tests, no restore, no dependency rebuild. LeaseInvoiceGenerationTests, LeaseAgreementReadContractTests, OverdueAgreementReportTests and OutstandingAgreementsReportTests passed 58/58. Existing project warnings remain. The new year-end case checks a closed lease, ignored archived rent, a 20 discount, and amounts of 792 and 88 with taxes of 39.60 and 4.40.
- Angular 81dc1cac. Standard ChromeHeadless test run with lease agreement, lease generation and invoice list includes passed 136/136. ESLint passed on the changed spec. The new test covers skipped agreements, duplicate selections, distinct periods on the same lease, read-only branch exclusion, preview failure and clearing stale state on a fresh search.
- No production source changes. Physical phone, printer, Arabic print output, final paired hosting and independent financial acceptance remain open.
