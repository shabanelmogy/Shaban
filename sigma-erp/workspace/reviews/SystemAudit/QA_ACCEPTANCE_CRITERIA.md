# QA acceptance and closure rules

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-14 · documentation only |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Test runs](QA_EXECUTION_TRACKER.md) · [Defects](DEFECT_REGISTER.md) · [Accounting](ACCOUNTING_VALIDATION_MATRIX.md) · [Integration](INTEGRATION_TEST_MATRIX.md) · [Responsive UI](RESPONSIVE_UI_QA_MATRIX.md) · [Regression](REGRESSION_TEST_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md) · [Data Reset](DATA_RESET_COVERAGE.md)

This is a proposed operating procedure for the audit. Existing owner decisions and [business contracts](BUSINESS_RULES_DECISION_REGISTER.md) retain priority. No runtime, deployment, reset or financial posting is authorized here.

Use the [single start checklist](EXECUTION_READINESS.md#start) for G0. The [operation scope](QA_EXECUTION_TRACKER.md#scope) owns the denominator and the [cycle dashboard](QA_PROGRESS_DASHBOARD.md) records each signed snapshot.

## Gates

| Gate | Accountable role | Evidence required to advance | If missing |
| --- | --- | --- | --- |
| G0 · Environment | Release coordinator | Name builds, profile, company, permitted branches, roles, language, currency, period, isolated fixtures, restore point and permitted operations. Run applicable integration checks before relying on live results. | Block the dependent run. Continue independent source work. |
| G1 · Screen intake | Module owner | Connect the root and all child modes to menu and alternate paths. List operations, dialogs, exports, API actions and non-route jobs. Name upstream inputs and downstream readers, an X record or justified absence, and the applicable setting keys. | Check [both directions](CROSS_SCREEN_IMPACT_REGISTER.md#reverse). Root coverage alone leaves G1 open. |
| G2 · Expected behavior | Business reviewer | Freeze one testable expectation per operation, actor and state. Include access, branch, state transition, data example, failure response, concurrency, reports and rollback. Link pending decisions. | Block affected variants. Never infer a pass from current behavior. |
| G3 · Data ownership | Data owner | Map each changed store, table, condition and child to a DR decision per applicable mode. Reconcile protected records, other tenants and retained history. Read-only surfaces identify the true writer. | Unclassified data blocks closure. Do not run a reset. |
| G3a · Historical data | Data owner and QA | Attach the [correction record](DATA_CORRECTION_REGISTER.md#gate) or explain why no legacy data applies. Include field provenance, exclusions, recovery, a dry run, counts and downstream tests across affected phases. | Keep conflicting rows and affected variants open. A trial assignment is never a product default. |
| G4 · Evidence | QA reviewer | Separate source traces, automated runs, visible browser checks, finance reconciliation and performance evidence. Record every applicable variant, including denial, retry, RTL, accessibility and data boundaries. | No coverage credit for pending, stale or unevidenced results. |
| G5 · Regression | Module and QA leads | Include applicable [K variants](REGRESSION_TEST_MATRIX.md#variants), record trigger selection, retest original failures and downstream effects, and resolve defects. S1 and S2 block acceptance. Lower severity deferrals need explicit business acceptance, compensation and expiry. | Reopen affected checks after a build, configuration or contract change. |
| G6 · Owner sign-off | Business owner | Require complete applicable scope, all mandatory variants passing, no unresolved blockers and explicit review of residual risks. Confirm guide coverage and limits. | Keep owner verification pending. An exception never converts a failed test to Pass. |

## Counting rules

The owner identified CustomerMVC as temporary on 2026-12-14. Its ten [retirement references](PLATFORM_QA_MATRIX.md#mvc) fall outside active scope. Keep the 38 portal registrations and all shared service behaviors in scope. Revisit this decision if a retained operation still depends on the temporary host.

Freeze the applicable operation and variant list per revision before counting. Use root + mode + operation + actor + state + data and layout variant as the coverage key. A redirect tests arrival, context and permission separately from the destination behavior. Approved exclusions carry a reason, evidence, author and date and stay outside the denominator.

- Execution coverage = unique current variants with evidenced Pass or Fail divided by all applicable variants.
- Verified operation coverage = operations for which every mandatory variant passed divided by all applicable operations.
- Pass rate = Pass divided by Pass plus Fail, using the latest valid attempt per variant. Keep previous attempts in history. Publish Blocked, Not Run, excluded and expired evidence separately.
- Where scope is incomplete or the denominator is zero, report “not measured”. Do not use route, field or scenario counts as a success percentage.

Example only. Ten applicable variants with six Pass, one Fail, two Blocked and one Not Run give 70% execution coverage and 85.7% pass rate. They cannot establish operation coverage without the operation-to-variant mapping. The slice remains open.

## Sign-off record

| Slice and revision | Scope and exclusions | Coverage and outcomes | Defects, dependencies and DR | Evidence | Owner and date | Decision |
| --- | --- | --- | --- | --- | --- | --- |
| {slice} | operations and variants | counts, ratios and missing checks | IDs and expiry | run and guide links | named approver | Open, Blocked or Accepted |
| Wave 1 · 15 Dec 2026 | Payment, Receipt and related roots | 28 earlier local VQ samples, 9 pilot rows pending acceptance | D06 priority deferred. D12 indicative. [S2 fixes](DEFECT_REGISTER.md#retest-10) retested locally. Target device, historical controls and load variability pending. | [Cycle 12](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-12) · [Catalogue retests](DEFECT_REGISTER.md#retest-12) · [Data ownership](DATA_RESET_COVERAGE.md#voucher-ownership-12) · [V83](PHASE_ONE_FINANCE_RECONCILIATION.md) | [Independent Finance review pending](PHASE_ONE_FINANCE_REVIEW_AR.md) | Open per owner direction. No separate technical sign-off. |
| Wave 2 · cycle 08 | Sites 74 and 75 published | Hosted bill 11 and selected assets verified | [External checks](PHASE_TWO_EXTERNAL_REVIEW_AR.md) and remaining historical exceptions | [Run](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-08) | Trial only | Financial and external acceptance open |
| Wave 2 · cycle 07 | Local selection complete, D03 confirmed | 89 backend, 5 Angular, branch 2 statements and output | [External checks](PHASE_TWO_EXTERNAL_REVIEW_AR.md), hosted bill 11 and legacy exceptions | [Run](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [Findings](DEFECT_REGISTER.md#wave-two-07) | Trial only | External acceptance open |
| Wave 2 · cycle 06 | Advance funding, retry and cancellation | Four matching tax payloads, 12 final views, four A4 outputs | [History](DATA_CORRECTION_REGISTER.md#review-06), closed periods, branch visibility, operator and finance review | [Run](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06) · [Findings](DEFECT_REGISTER.md#wave-two-06) | Local application checks and hosted read-only review | Open. Phase one remains separate. |
| Wave 2 · cycle 05 | Procurement, historical records, cross-phase retest | 38 backend, 5 branch, 4 component passes. 90 trial rows corrected. | [Remaining records](DATA_CORRECTION_REGISTER.md#pending), D03, operator and device review | [Run](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) · [Findings](DEFECT_REGISTER.md#wave-two-05) | Local application checks and hosted data verification | Open. Phase one remains separate. |
| Wave 2 · cycle 04 | Local SQL Server and browser | 8/8 backend, 47/47 Angular, four concurrent pairs, 12 PDFs | U04 partial, D03 and real devices pending | [Runtime](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) · [Findings](DEFECT_REGISTER.md#wave-two-04) | Local evidence only | Open. No new root or phase approval. |
| Wave 2 · cycle 03 | Billing policy, returns, advance and allocation | 93/93 backend and 20/20 Angular. No root accepted. | B-06 confirmed, B-08 corrected locally. D03, device, operator, concurrency and historical checks pending. | [Reconciliation](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Findings](DEFECT_REGISTER.md#wave-two-03) | Owner confirmed rental rebilling only. | Open. Phase one still awaits independent financial approval. |
| Wave 2 · cycle 02 | Local correction retest | 265/265 backend, 232/232 Angular. No root accepted. | B-06 policy, D03, device, operator and historical checks pending | [Reconciliation](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-02) · [Findings](DEFECT_REGISTER.md#wave-two-02) | Codex recorded local results only. | Open. Phase one still awaits independent financial approval. |
| Wave 2 · 16 Dec 2026 | Customer billing, invoice sources, advance allocation, procurement and report samples | 255/261 backend, 196/198 Angular after five exclusions, 25/25 service comparisons. No root accepted. | [Six findings](DEFECT_REGISTER.md#wave-two-01), D03, operating roles and live-store ownership pending | [First cycle](PHASE_TWO_BILLING_AUDIT_RESULTS.md) | Codex recorded evidence. Business review pending. | Open. Phase one approval remains independent. |

Reconcile each source with all consumers under [Master7](../../../master/07-end-to-end-reconciliation-and-final-report.md). For measurements record dataset size, warm and cold attempts, duration, request and query counts, output size and relevant plan evidence. [D12](BUSINESS_RULES_DECISION_REGISTER.md#d12) remains open until [workload-specific targets](PERFORMANCE_AND_RECOVERY.md#targets) are agreed. Record historical compatibility and recovery results before accepting affected writes. Preserve prior acceptance history when reopening.
