# Performance, compatibility and recovery

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-14 · documentation only |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Readiness](EXECUTION_READINESS.md) · [Progress](QA_PROGRESS_DASHBOARD.md) · [Vouchers](VOUCHER_QA_VARIANTS.md) · [Lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) · [Platform](PLATFORM_QA_MATRIX.md) · [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) · [Attempts](QA_EXECUTION_TRACKER.md#attempts) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

<a id="startup"></a>

## Phase 3.5 · First visit and first use after idle

| Case | Procedure | Correctness and measurement |
| --- | --- | --- |
| PF07 | With fresh browser contexts, compare root, direct sign-in and a protected URL. Delay or block all preparation GETs. Repeat with a valid session. | Measure navigation to visible submit, JS requests and uncompressed bytes. Verify destination, query and fragment, session cleanup and no protected download for signed-out users. |
| PF08 | Compare fresh process warm-up with the same local QA connection. Separate service start, mapper, model and SQL. Probe the trial route and the non-trial boundary. | Anonymous requests must carry no credentials or tenant data. A response indicates process liveness only. Check the first authenticated read separately. |
| PF09 | Record idle interval if known. Separate Security and ERP OPTIONS, login POST, dashboard snapshot, first rendered data and a repeat filtered read. | Record timeouts, HTTP status, row counts and duplicates. Compare desktop and mobile viewport. Distinguish local code from deployed code. |

[Initial evidence](evidence/Z35-20261218-01/README.md) · [Trial deployment and idle samples](evidence/Z35-20261218-02/README.md) · [Follow-up release and recovery](evidence/Z35-20261218-03/README.md) · [Branch and language retest](evidence/Z35-20261218-04/README.md) · [Phase report](PHASE_THREE_HALF_STARTUP_RESULTS.md). A first observation after a quiet interval does not prove an IIS recycle. Keep small diagnostic samples separate from D12 distributions.

<a id="targets"></a>

## Performance decision D12

These sample workloads and budgets are proposals for repeatable comparison. [D12](BUSINESS_RULES_DECISION_REGISTER.md#d12) stays open until operations and the business owner approve or replace them for a specified environment. Record a valid baseline even when no threshold has been agreed. Never grant a performance pass using an unapproved target.

[Cycle 10](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) · PF04, 48 final service calls reconciled. Annual 100,000-row median was 772 ms in report scope and 2,408 ms for whole documents without Chrome. An intermediate 29.7 s grant wait and rollback timeout warrant follow-up. [Measurements](evidence/Z1-20261215-10/ledger.csv) · [PERF-V18](DEFECT_REGISTER.md#retest-10).

[Cycle 11](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-11) · [PF04 grant sensitivity](evidence/Z1-20261215-11/grants.csv) checked row order and each running balance. No timeout across 32 service calls. Original-currency opening is the next item to profile, with six monthly calls above five seconds. D12 remains indicative.

Owner direction on 15 December 2026 · keep timings indicative. [V69](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) includes a timeout during overlapping work and 12 correct repeat reads across one and two branches. Do not count the repeat as an approved service level.

| ID | Isolated fixture and action | Candidate warm p95 | Additional observation |
| --- | --- | --- | --- |
| PF01 | 1,000 then 10,000 vouchers in one branch. Filter, sort and fetch 25 rows, first and last nonempty page. | 2 s to usable rows | Confirm filtered total, stable IDs, query count and response size. |
| PF02 | Open a draft with 1, 20 and 100 lines. Change party and reload one dependent lookup. | 2 s to usable editor | Track calls per line, unnecessary reloads and stale choices. |
| PF03 | Save, then separately approve a 20-line balanced voucher in an isolated copy. Compare one operator with two competing edits. | 3 s per confirmed action | No double posting or partial allocation. Measure lock wait and retries separately. |
| PF04 | Query one month then a year across 100,000 ledger movements. Compare one branch and company-wide totals. | 5 s to visible first page | Reconcile opening, movement and closing. Count queries and retained rows. |
| PF05 | Export 10,000 filtered rows including Arabic descriptions. Repeat with a page boundary through a subtotal. | 15 s to complete artifact | Compare IDs, row count, totals, encoding and file size. Separate queue wait from generation. |
| PF06 | Load portal overview and plan list with 100 then 1,000 synthetic company records. Compare with one empty company. | 3 s to usable content | Capture site-specific timings and ensure unavailable data stays distinct from zero. |

1. Freeze build, hardware, browser, network, clock, dataset and operation boundaries. Use an approved isolated environment. Compare the same fixture on the baseline and candidate. Record one cold observation per fresh session for three sessions, then three excluded warmups and 30 measured warm samples per cell. Use fresh equivalent copies for writes.
2. Sort completed durations. Use nearest rank at 50% and 95% of the successful sample count, rounded up. For 30 successes these are observations 15 and 29. Report failures, timeouts, partial data and cancellations separately. Incomplete planned samples or incorrect output keep the check open even if timings are fast.
3. Record request, query and row counts, bytes, client render, elapsed time, dataset shape and plan reference if available. Compare like with like. Explain increased work per row and response time changes. No load run on a shared host is part of this plan.

| Profile and PF ID | Candidate and baseline | Actual sample sizes and errors | Cold range, warm p50 and p95 | Counts and evidence | Approved limit, owner, date and scope | Decision |
| --- | --- | --- | --- | --- | --- | --- |
| {profile / workload / volume} | revision pair | planned and actual | ms | sanitized traces | pending | Not Run |
| PF01 · 1k and 10k vouchers | Local a177d6a8 plus changes | 8 × 30 successful warm reads per run | [V62](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) | 25 rows first and last, three warmups excluded | D12 pending | No browser timing |
| PF02–03 · drafts and decisions | Same local profile | 18 detail opens, two approvals and retries | 20-line approval 694 / 270 ms | [V62 and V65](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) · one posting per success | D12 pending | Partial |
| PF04 · 100k movements | Before and after opening aggregation | Three reads per cell per version | October after 4,002–5,525 ms | [V63](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) · annual and monthly closed at 100k | D12 pending | Partial |
| PF05 · 10k unlinked receipts | Before and after action lookup change | 100 pages per run, two workbook replays | 16,370 then 4,081 ms service samples | [V64](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) · 400 → 200 reads | D12 pending | Output matched, timing open |

<a id="history"></a>

## Historical compatibility

Use [FX05–FX08](EXECUTION_READINESS.md#fixtures). For each row record the old ID, immutable fields, current lookup, permitted action and result after refresh and reprint. Include a new control document created after the change.

| Variant | Change in isolated copy | Acceptance condition |
| --- | --- | --- |
| HX01 | Change method mapping, party group and cost center after posting. | Preserve recorded account IDs and amounts. Revalidate a pending document under its own policy. Escalate disputed precedence to [D06](BUSINESS_RULES_DECISION_REGISTER.md#d06). |
| HX02 | Change rate, party name, tax profile and terms after invoice creation. | Identify each live field and frozen field. Check stored tax, due date and rate against the original posting and compare new output separately. |
| HX03 | Open a legacy voucher without purpose, a GRN-only draft and a receipt whose journal ownership is ambiguous. | No inferred classification, fabricated line or invented approval history. Keep unsupported actions blocked and report the original state. |
| HX04 | Disable a policy with retained levels while an attempt is pending. Compare with a clean document and no policy. | Preserve assigned decisions and history. Apply the [direct decision exceptions](DOCUMENT_LIFECYCLE_MATRIX.md#exceptions) independently. |
| HX05 | Read an older saved setting through both editors and change one unrelated field. | Preserve unknown values and ownership. Compare persisted payload, effective consumer and next reload. Record any rename under [D08](BUSINESS_RULES_DECISION_REGISTER.md#d08). |
| HX06 | Amend a plan with an existing trial, an old quote and an unsubmitted registration. | Verify effective version separately for each reader against the approved platform rule. Preserve accepted history. Hold disputed pricing or eligibility for owner review. |

<a id="recovery"></a>

## Interruption and recovery

[Cycle 07 · V65](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) used a checksum-verified copy-only backup restored to a separate database. Two concurrent saves and two competing approvals confirmed the conflict branches and committed state. This covers a local restore and write conflicts. Forced process loss and target-provider recovery remain separate checks.

[Cycle 08 · V66–V71](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) adds four cheque races, three interrupted transactions, one committed action with a lost response, cross-branch numbering and an offline save. The observer reconciled SQL state before retrying. RC05 and RC07 cover separate platform and delivery operations. RC08 is conditional on an unreadable restore.

Use a controlled test double and known transaction boundaries. Never repeat an uncertain financial action until the original outcome has been reconciled. Record attempt IDs, source IDs, correlation reference, before and after totals, durable outcome and recovery owner. Keep evidence redacted.

| Variant | Interruption | Expected behavior and follow-up |
| --- | --- | --- |
| RC01 | Connection lost before submission | Preserve the editable draft or show explicit recovery. Verify no server record, then submit once and compare the saved document. |
| RC02 | Confirmed rejection during posting or second allocation line | Verify unchanged approval, journal, allocations and outstanding balance. Restore the fixture prerequisite and retry once. |
| RC03 | Save committed but reply lost | Read back by the supported business reference. Confirm one document and one effective posting. Apply [D15](BUSINESS_RULES_DECISION_REGISTER.md#d15) to distinguish a repeat from a new allocation. Leave uncertain ownership blocked. |
| RC04 | Two editors allocate the last 40 or save the same revision | Reconcile accepted capacity and a visible conflict or approved resolution. No negative capacity, stale overwrite or extra journal. Run [T27](END_TO_END_TEST_SCENARIOS.md#t27) across branches separately. |
| RC05 | Interruption after sending a registration or during provisioning | Resume by stored reference. Match one registration, company, subscription and owner or a visible pending step. Reconcile [I11](INTEGRATION_TEST_MATRIX.md#i11). |
| RC06 | Expiry, branch switch or access loss during a long read | Recover through normal sign-in or reload. Ignore late results for the former scope. Reconcile the saved draft before retry. |
| RC07 | Delivery stub rejects a message or the log cannot be written | Distinguish attempted, accepted, rejected and unknown delivery. Verify business-state ownership and ensure no repeated submission during recovery. |
| RC08 | Candidate cannot read the restored isolated fixture | Stop the slice. Verify the prior compatible package and copy with the release owner. Reconcile schema, row counts, journals, pending work and control company before resuming. |

Record [attempts](QA_EXECUTION_TRACKER.md#attempts) with PF, HX or RC and the parent operation. Use [R12](REGRESSION_TEST_MATRIX.md#r12) for measurement and the affected business packs for correctness and recovery.

## Phase 6.5 · Protected workspace and first visible snapshot

[Z65-20261221-01](PHASE_SIX_HALF_STARTUP.md) extends PF07–PF09. Compare the same browser profile from submit to a timestamped snapshot, separate the first page transfer, request start, first byte, branch reads and permission response. Check the [network evidence](evidence/Z65-20261221-01/README.md) before attributing a slow login to a service. Keep D12 advisory and record the actual idle interval.
