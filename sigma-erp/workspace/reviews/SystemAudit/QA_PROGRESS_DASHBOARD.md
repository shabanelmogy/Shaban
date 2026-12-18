# QA progress by module and cycle

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-18 · phase three in progress, previous approvals open |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Readiness](EXECUTION_READINESS.md) · [Progress](QA_PROGRESS_DASHBOARD.md) · [Vouchers](VOUCHER_QA_VARIANTS.md) · [Lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) · [Platform](PLATFORM_QA_MATRIX.md) · [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) · [Attempts](QA_EXECUTION_TRACKER.md#attempts) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

## Current position · 2026-12-18

[Phase 3.6](QA_EXECUTION_TRACKER.md#date-range-layout) · Date range clipping was reproduced with expanded navigation. Local checks passed on 17 routes and the hosted retest passed on three routes in both directions. Physical display verification remains open. No screen counts changed.

[Phase 3.5](PHASE_THREE_HALF_STARTUP_RESULTS.md) · Deployed to all five trial sites. [Hosted runs](QA_EXECUTION_TRACKER.md#startup-hosted) confirmed complete sessions at both widths. [ST13–ST17](QA_EXECUTION_TRACKER.md#startup-retest) passed after the follow-up deployment. [ST18–ST22](QA_EXECUTION_TRACKER.md#startup-branch-language) passed with 76 backend tests and four hosted sessions. The dashboard appeared in 6.125 s on mobile and 5.858 s on desktop after independent idle periods. Continue monitoring first login, 503 and variable language latency. D12 and independent acceptance remain open. No screen counts changed.

[O50–O54](QA_EXECUTION_TRACKER.md#wave-three-09) cover the merged release on five trial sites. First and repeat sign-ins and lease reads returned 200. First reads were slow. [Phase three remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-09) for financial and external acceptance.

[O45–O49](QA_EXECUTION_TRACKER.md#wave-three-08) cover sign-in recovery, split lease VAT and the 24 trial agreements. [Phase three is open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-08) for hosted verification and external acceptance.

[O40–O44](QA_EXECUTION_TRACKER.md#wave-three-07) reconciled [24 synthetic leases](DATA_CORRECTION_REGISTER.md#trial-three-07) and verified hosted reads after a retry. [Phase three stays open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-07).

[O35–O39](QA_EXECUTION_TRACKER.md#wave-three-06) restored the default Angular test configuration, exercised attachment replacement during disconnect and reviewed [24 overdue contracts](DATA_CORRECTION_REGISTER.md#trial-three-06). [Phase three remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-06).

[O27–O34](QA_EXECUTION_TRACKER.md#wave-three-05) completed the local UI quotation journey through early return and verified the register, quota and pricing fixes. [External acceptance remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-05).

[O21–O26](QA_EXECUTION_TRACKER.md#wave-three-04) verified lease file access and interrupted writes, a block warning, closed-month prevention and posted lease prices after a source edit. [Phase three remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-04).

[O15–O20](QA_EXECUTION_TRACKER.md#wave-three-03) verified the corrected local date-to-date and tax case, positive rental extension, checklist order and matching print samples. [Fifteen historical pairs](DATA_CORRECTION_REGISTER.md#trial-three-03) remain under review. [Acceptance is open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-03).

[O06–O14](QA_EXECUTION_TRACKER.md#wave-three-02) added local lifecycle, concurrency, print and [posting evidence](evidence/Z3-20261217-02/README.md). The four parent scenarios remain open. [Financial review and remaining checks](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-02) · [Hosted exceptions](DATA_CORRECTION_REGISTER.md#trial-three-02).

[Phase three](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md) · [O01–O05](QA_EXECUTION_TRACKER.md#wave-three-01) opened T11, T12, T22 and T41. Decisions D04 and D05 recorded. [Screen settings](PHASE_THREE_SCREEN_SETTINGS.md) cover the 51 entry points as a checklist. K variants remain unaccepted. [Demo exceptions](DATA_CORRECTION_REGISTER.md#trial-three) remain open.

## Earlier cycles through 2026-12-16

[Phase two, cycle 07](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · Local selection complete. D03 confirmed. [External sign-off](PHASE_TWO_EXTERNAL_REVIEW_AR.md) pending. [Cycle 08](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-08) verified bill 11 on the published trial and lifted its demo exclusion. Historical rows below reflect the status on each run date.

[Phase zero results](PHASE_ZERO_AUDIT_RESULTS.md) · Reviewed 21 roots and 68 registrations. Phase zero results across runs include 334 BranchAccess, 56 platform and 29 portal checks passing. The final targeted rerun passed 44/44, including all five earlier failures. [Attempt history](QA_EXECUTION_TRACKER.md#zero-runs) separates test repairs from product outcomes. [Cycle 02](PHASE_ZERO_AUDIT_RESULTS.md#runtime) ran all five local components and public site checks. [Cycle 03](PHASE_ZERO_AUDIT_RESULTS.md#hosted) verified hosted trial login and data. The separate 16-case report selection passed. [Cycle 04](PHASE_ZERO_AUDIT_RESULTS.md#closure) closed the trial baseline with two verified exports and hosted Edge checks. I12 remains a failed Production check with work deferred by the owner. No module acceptance or business pass rate yet. Counts below track operation definitions only.

[Phase one through cycle 02](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-02) · Backend 274/289 distinct tests passed across two cycles. The 15 failures were recorded in [triage](DEFECT_REGISTER.md#wave-one-follow-up). Angular components passed 314/314 on repeat after 312/314. Partial evidence covers all eleven roots. No root closed.

[Cycle 03](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-03) · 19 scoped Chrome checks, 16 workbook comparisons and relational branch diagnostics. U06 now has partial evidence. No additional VQ or core sign-off.

[Cycle 04](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-04) · Seven additional voucher variants passed locally. Six bank matches reconciled. [Cheque dates, sale status and card net](DEFECT_REGISTER.md#banking-review) entered retest in cycle 05. LC31 and LC32 now have partial evidence.

[Cycle 05](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) · The backend selection passed 290/290 including the 15 earlier failures. After the center guard, the focused 6/6 and related 66/66 reruns passed (292 distinct test names across all three runs). Angular passed 337/337. Separate Chrome checks passed for 12 dialogs, 21 output and print cases and two payroll exports. [Review worksheet](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#review-05). [Retest evidence](DEFECT_REGISTER.md#fixes-05) supersedes earlier open findings for the tested conditions. Independent acceptance is pending.

[Cycle 06](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) · Local Chrome sign-in with six profiles, three decisions and seven workbook comparisons. Four single-page print captures. 365/365 selected tests passed. [Statement review](QA_EXECUTION_TRACKER.md#wave-one-live) separates ledger agreement from the supplier outstanding filter. Independent acceptance remains open.

[Cycle 07](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) · Supplier Outstanding now includes earlier unpaid bills. The December list, both exports and the ledger agree on 40 due. Two competing decisions could not consume the same balance. [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) include local observations. Independent review remains open.

[Cycle 08](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) · Supplier bank posting, four concurrent cheque pairs, interrupted writes, cross-branch journal numbers, two-branch ledger and receipt method filtering. [V73 reconciliation](PHASE_ONE_FINANCE_RECONCILIATION.md) covers six reporting windows. [T27](QA_EXECUTION_TRACKER.md#qt27) moved from Not Run to Open. On 15 December the owner kept the phase open until independent financial acceptance and requested indicative timings only.

[Cycle 10](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) · Both [S2 mobile findings](DEFECT_REGISTER.md#retest-10) passed local retests. PF04 remains under observation. [Independent Finance review](PHASE_ONE_FINANCE_REVIEW_AR.md) and acceptance-device checks remain open.

[Phase two, cycle 05](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) · 43 backend checks and four scoped component cases passed. [Hosted corrections](DATA_CORRECTION_REGISTER.md#batch-05) affected 90 records. [Unresolved sources](DATA_CORRECTION_REGISTER.md#pending) remain open. No new acceptance.

[Phase two, cycle 04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) · Four SQL Server races reconciled. Chrome covered 156 light layout states, 32 dark searches and 12 PDFs. U04 is now Open after line editor sampling. [B-09 through B-14](DEFECT_REGISTER.md#wave-two-04) passed local retests within the stated limits. Phase one finance approval remains pending.

[Phase two, cycle 03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 93/93 backend and 20/20 Angular checks passed locally. The owner confirmed B-06. [B-08](DEFECT_REGISTER.md#wave-two-03) passed local retests on both bill allocation paths. All 13 scenarios remain open for operational acceptance.

[Phase two, cycle 02](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-02) · 265/265 local .NET and 232/232 Angular checks passed with no file exclusions. [Local retests](DEFECT_REGISTER.md#wave-two-02) cover B-01 to B-05 and B-07. B-06 was awaiting a decision during that run. Both phases remain open.

[Phase two, cycle 01](PHASE_TWO_BILLING_AUDIT_RESULTS.md) · T01–T04, T06–T10 and T21 moved from Not Run to Open. T05, T17 and T38 retain their earlier evidence and remain open. Six .NET failures, two repeated Angular failures and five blocked spec files are recorded in the [findings](DEFECT_REGISTER.md#wave-two-01). No phase one sign-off.

| Scope | Definitions or rows | Current status | Authoritative ledger |
| --- | ---: | --- | --- |
| ERP inventory | 260 roots, 28 groups | Open | [Screens](SYSTEM_SCREEN_REVIEW_TRACKER.md) |
| Core | 45 business, 16 accounting, 12 integration, 8 UI | 14 Not Run · 56 Open · 1 Deferred · 5 local and 5 trial passes | [Cases](QA_EXECUTION_TRACKER.md#case-index) |
| ERP extensions | 200 K variants | 200 Not Run | [Root variants](QA_EXECUTION_TRACKER.md#variants) |
| Voucher pilot | 9 PILOT and 28 VQ rows | 9 PILOT rows awaiting acceptance · 28 local VQ samples passed | [Pilot](QA_EXECUTION_TRACKER.md#pilot) and [voucher variants](VOUCHER_QA_VARIANTS.md) |
| Approval | 76 LC rows | 12 Open · 64 Not Run | [Lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) |
| Platform | 38 active PORT rows | 4 Open · 34 Not Run | [Platform](PLATFORM_QA_MATRIX.md) |
| Cross-cutting | 6 PF, 6 HX and 8 RC scenarios | Partial local checks. No performance verdict | [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) |
| Rules | 12 Confirmed, 2 Derived, 3 Missing, 3 Uncertain, 1 Conflicting | Review nonconfirmed items by operation | [Decisions](BUSINESS_RULES_DECISION_REGISTER.md) |

<a id="modules"></a>

[Cycle 11](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-11) · The earlier 485 backend cases and 367 frontend cases passed. The broader backend run had [17 failures](DEFECT_REGISTER.md#retest-11) in additional catalogue tests. Ledger checks matched with limited query grants and a separate synthetic foreign currency. Acceptance is open.

[Cycle 12](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-12) · The 17 additional failures in Cycle 11 all passed by name. The [model preview](DATA_RESET_COVERAGE.md#voucher-ownership-12) requires owner review. [Financial approval](PHASE_ONE_FINANCE_REVIEW_AR.md) remains pending.

## Module worksheet

The [runtime results](QA_EXECUTION_TRACKER.md#runtime-runs) cover selected variants only. T26 and I05 share evidence. No complete module or portal registration has passed all of its variants.

K counts describe the second inventory batch only. Every group also needs the relevant original paths and operation-level scope. Reports already had a primary mapping. Pending means the applicable variant denominator is still unknown. Keep portal results outside ERP totals. Use one authoritative home for each operation and reference shared attempts across modules.

| Group | Roots | K coverage | Pass | Fail | Blocked | Closed roots | Not Run after scope freeze | Run IDs and open items |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| [Access](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-access) | 3 | 3 · [K001](QA_EXECUTION_TRACKER.md#k001)–[K003](QA_EXECUTION_TRACKER.md#k003) | 0 | 0 | 0 | 0 | Pending | — |
| [Vouchers](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-vouchers) | 24 | 14 · [K004](QA_EXECUTION_TRACKER.md#k004)–[K017](QA_EXECUTION_TRACKER.md#k017) | 0 | 0 | 0 | 0 | Pending | [Cycle 01](QA_EXECUTION_TRACKER.md#voucher-runs) · [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| [UserGuide](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-userguide) | 1 | 1 · [K018](QA_EXECUTION_TRACKER.md#k018) | 0 | 0 | 0 | 0 | Pending | — |
| [Dashboard](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-dashboard) | 1 | 1 · [K019](QA_EXECUTION_TRACKER.md#k019) | 0 | 0 | 0 | 0 | Pending | — |
| [Accounts](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-accounts) | 23 | 20 · [K020](QA_EXECUTION_TRACKER.md#k020)–[K039](QA_EXECUTION_TRACKER.md#k039) | 0 | 0 | 0 | 0 | Pending | — |
| [Billing](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-billing) | 2 | 2 · [K040](QA_EXECUTION_TRACKER.md#k040)–[K041](QA_EXECUTION_TRACKER.md#k041) | 0 | 0 | 0 | 0 | Pending | — |
| [Data Entry Corrections](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-data-entry-corrections) | 2 | 2 · [K042](QA_EXECUTION_TRACKER.md#k042)–[K043](QA_EXECUTION_TRACKER.md#k043) | 0 | 0 | 0 | 0 | Pending | — |
| [Equipment Rental](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-equipment-rental) | 7 | 4 · [K044](QA_EXECUTION_TRACKER.md#k044)–[K047](QA_EXECUTION_TRACKER.md#k047) | 0 | 0 | 0 | 0 | Pending | — |
| [Sales](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-sales) | 4 | 4 · [K048](QA_EXECUTION_TRACKER.md#k048)–[K051](QA_EXECUTION_TRACKER.md#k051) | 0 | 0 | 0 | 0 | Pending | — |
| [Fleet](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-fleet) | 18 | 18 · [K052](QA_EXECUTION_TRACKER.md#k052)–[K069](QA_EXECUTION_TRACKER.md#k069) | 0 | 0 | 0 | 0 | Pending | — |
| [Lease](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-lease) | 10 | 7 · [K070](QA_EXECUTION_TRACKER.md#k070)–[K076](QA_EXECUTION_TRACKER.md#k076) | 0 | 0 | 0 | 0 | Pending | — |
| [Limousine](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-limousine) | 11 | 8 · [K077](QA_EXECUTION_TRACKER.md#k077)–[K084](QA_EXECUTION_TRACKER.md#k084) | 0 | 0 | 0 | 0 | Pending | — |
| [Movements](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-movements) | 7 | 7 · [K085](QA_EXECUTION_TRACKER.md#k085)–[K091](QA_EXECUTION_TRACKER.md#k091) | 0 | 0 | 0 | 0 | Pending | — |
| [Rental](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-rental) | 8 | 5 · [K092](QA_EXECUTION_TRACKER.md#k092)–[K096](QA_EXECUTION_TRACKER.md#k096) | 0 | 0 | 0 | 0 | Pending | — |
| [Staff](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-staff) | 7 | 6 · [K097](QA_EXECUTION_TRACKER.md#k097)–[K102](QA_EXECUTION_TRACKER.md#k102) | 0 | 0 | 0 | 0 | Pending | — |
| [Customers](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-customers) | 8 | 5 · [K103](QA_EXECUTION_TRACKER.md#k103)–[K107](QA_EXECUTION_TRACKER.md#k107) | 0 | 0 | 0 | 0 | Pending | — |
| [HRM](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-hrm) | 21 | 17 · [K108](QA_EXECUTION_TRACKER.md#k108)–[K124](QA_EXECUTION_TRACKER.md#k124) | 0 | 0 | 0 | 0 | Pending | — |
| [Stock](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-stock) | 11 | 7 · [K125](QA_EXECUTION_TRACKER.md#k125)–[K131](QA_EXECUTION_TRACKER.md#k131) | 0 | 0 | 0 | 0 | Pending | — |
| [stockReports](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-stockreports) | 8 | 7 · [K132](QA_EXECUTION_TRACKER.md#k132)–[K138](QA_EXECUTION_TRACKER.md#k138) | 0 | 0 | 0 | 0 | Pending | — |
| [Suppliers](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-suppliers) | 4 | 2 · [K139](QA_EXECUTION_TRACKER.md#k139)–[K140](QA_EXECUTION_TRACKER.md#k140) | 0 | 0 | 0 | 0 | Pending | — |
| [Transportation](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-transportation) | 7 | 3 · [K141](QA_EXECUTION_TRACKER.md#k141)–[K143](QA_EXECUTION_TRACKER.md#k143) | 0 | 0 | 0 | 0 | Pending | — |
| [Workshop](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-workshop) | 9 | 7 · [K144](QA_EXECUTION_TRACKER.md#k144)–[K150](QA_EXECUTION_TRACKER.md#k150) | 0 | 0 | 0 | 0 | Pending | — |
| [Administration](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-administration) | 44 | 41 · [K151](QA_EXECUTION_TRACKER.md#k151)–[K191](QA_EXECUTION_TRACKER.md#k191) | 0 | 0 | 0 | 0 | Pending | — |
| [Banking](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-banking) | 8 | 1 · [K192](QA_EXECUTION_TRACKER.md#k192) | 0 | 0 | 0 | 0 | Pending | [V15–V17](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-check) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| [Loan](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-loan) | 3 | 3 · [K193](QA_EXECUTION_TRACKER.md#k193)–[K195](QA_EXECUTION_TRACKER.md#k195) | 0 | 0 | 0 | 0 | Pending | — |
| [Assets](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-assets) | 6 | 3 · [K196](QA_EXECUTION_TRACKER.md#k196)–[K198](QA_EXECUTION_TRACKER.md#k198) | 0 | 0 | 0 | 0 | Pending | — |
| [Reports](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-reports) | 1 | 0 · prior paths | 0 | 0 | 0 | 0 | Pending | — |
| [Support](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-support) | 2 | 2 · [K199](QA_EXECUTION_TRACKER.md#k199)–[K200](QA_EXECUTION_TRACKER.md#k200) | 0 | 0 | 0 | 0 | Pending | — |

| Platform group | Inventory | Pass | Fail | Blocked | Open / Not Run | Closed | Evidence |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| [Portal](PLATFORM_QA_MATRIX.md#portal) | 38 | 0 | 0 | 0 | 4 / 34 | 0 | [R05–R07](PHASE_ZERO_AUDIT_RESULTS.md#sessions) |

The 10 temporary CustomerMVC views are held in the [retirement inventory](PLATFORM_QA_MATRIX.md#mvc). They contribute neither pending tests nor completed tests to any active count.

## Update and reconcile

1. Freeze the candidate and store a [scope row](QA_EXECUTION_TRACKER.md#scope) for each applicable operation variant, including platform, control and performance checks. Record exclusions with decision and expiry separately. Do not add rows across planning families to infer coverage.
2. Match [attempts](QA_EXECUTION_TRACKER.md#attempts) by cycle and variant. Use only the latest evidenced result for the current revision. Keep the original and retest linked. Reopen expired evidence. Keep known dependencies separate until an affected attempt is actually blocked.
3. Reconcile applicable variants = Pass + Fail + Blocked + Not Run. Resolve missing or duplicated assignments before computing [coverage and pass rate](QA_ACCEPTANCE_CRITERIA.md#counting-rules). Record affected S1/S2 defects, owner decisions, expiry and recovery evidence. A root closes only with all applicable operations accepted.
4. Copy the following summary for every module and the release. Preserve the prior snapshot and name its reviewer. Include open [defects](DEFECT_REGISTER.md), missing rules, unsupported paths and the next authorized action.

| Cycle and revision | Module and reviewer | Applicable operations and variants | Passed operations | Pass / Fail / Blocked / Not Run | Excluded / expired | Execution coverage / pass rate | S1 / S2 and decisions | G6 evidence and UTC |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Z0-20261214-02 | Shared dependencies · Codex | 11 case definitions touched | No closed roots | See core counts above | Hosted scope pending | No acceptance rate | [Evidence](PHASE_ZERO_AUDIT_RESULTS.md#runtime) | Open |
| Z0-20261214-03 | Phase zero · Codex | 11 core definitions with cumulative evidence | 7 scoped case passes | 7 / 1 / 1 / 70 plus 2 open | No complete module | Shared runs counted once | [Cycle 03](QA_EXECUTION_TRACKER.md#hosted-runs) | I12 failed |
| Z0-20261214-04 | Phase zero · Codex | 11 core definitions with cumulative evidence | 10 scoped case passes | 10 / 0 / 0 / 70 | 1 deferred · I12 failed in H06 | No module rate | [Trial decision](QA_EXECUTION_TRACKER.md#close-runs) | Trial only · 19:22 UTC |
| Z1-20261214-01 | Vouchers · Codex | 9 core definitions with new partial evidence | 3 VQ service passes | Core cumulative 10 / 0 / 0 / 61 plus 9 open | 1 deferred | No module rate | [Open findings](DEFECT_REGISTER.md#voucher-triage) | Open · 19:42 UTC |
| Z1-20261214-02 | Wave one · Codex | 35 core definitions with partial evidence | 8 VQ passes cumulative | Core 10 / 0 / 0 / 35 plus 35 open | 1 deferred | No module rate | [Open findings](DEFECT_REGISTER.md#wave-one-follow-up) | Open · 21:35 UTC |
| Z1-20261214-03 | Wave one · Codex | 36 core definitions with partial evidence | 8 VQ passes cumulative | Core 10 / 0 / 0 / 34 plus 36 open | 1 deferred | No module rate | [Output checks](QA_EXECUTION_TRACKER.md#wave-one-output) | Open · 21:50 UTC |
| Z1-20261215-04 | Banking and vouchers · Codex | 36 core definitions with partial evidence | 15 VQ passes cumulative | Core 10 / 0 / 0 / 34 plus 36 open | 1 deferred | No module rate | [Reconciliation and variants](QA_EXECUTION_TRACKER.md#wave-one-banking) | Open · 07:15 UTC |
| Z1-20261215-05 | Fixes and retests · Codex | 37 core definitions with partial evidence | 28 VQ samples passed | Core 10 / 0 / 0 / 33 plus 37 open | 1 deferred | No module rate | [V42–V52](QA_EXECUTION_TRACKER.md#wave-one-fixes) | Open |
| Z1-20261215-06 | Browser and statements · Codex | Selected pilot operations | Six profiles, four PDFs, seven workbooks | No change to core dispositions | 1 deferred | No module rate | [V53–V59](QA_EXECUTION_TRACKER.md#wave-one-live) | Open |
| Z1-20261215-07 | Supplier and voucher retest · Codex | Selected pilot operations | D21, five date windows, four workbooks, two print captures and two races | No change to core dispositions | 1 deferred | No module rate | [V60–V65](QA_EXECUTION_TRACKER.md#wave-one-cutoff) | Open |
| Z1-20261215-08 | Recovery and branch retest · Codex | Selected pilot and T27 operations | LocalDB copy and Chrome | Core 10 / 0 / 0 / 32 plus 38 open | 1 deferred | No module rate | [V66–V73](QA_EXECUTION_TRACKER.md#wave-one-recovery) | Open until Finance acceptance |
| Z1-20261215-09 | Mobile and desktop · Codex | T28, U01–03, U05–06, PF04 | Two S2 findings | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V74–V78](QA_EXECUTION_TRACKER.md#wave-one-devices) | Open until fixes and independent Finance acceptance |
| Z1-20261215-10 | UI and ledger · Codex | V79–V83 | Two S2 local retests passed | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V79–V83](QA_EXECUTION_TRACKER.md#wave-one-layout) | Open pending acceptance and Finance |
| Z1-20261215-11 | Regression · Codex | V84–V87 | 17 additional catalogue test failures | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V84–V87](QA_EXECUTION_TRACKER.md#wave-one-regression) | Open · acceptance and independent Finance pending |
| Z1-20261215-12 | Permission retests · Codex | V88–V90 | 56/56 and 13/13 focused retests | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V88–V90](QA_EXECUTION_TRACKER.md#wave-one-catalogue) | Open · owner decisions pending |
| Z2-20261216-08 | Trial publication · Codex | B-09 verified | Two API routes and two browser widths | Bill 11 demo cleared | Approvals open | No module rate | [B54–B56](QA_EXECUTION_TRACKER.md#wave-two-08) | [External review open](PHASE_TWO_EXTERNAL_REVIEW_AR.md) |
| Z2-20261216-07 | Receipts and billing · Codex | D03 confirmed | 89/89 backend, 5/5 Angular, two PDF and two workbook checks | Three local fixes | Hosted B-09 open | No module rate | [B45–B53](QA_EXECUTION_TRACKER.md#wave-two-07) | [External review open](PHASE_TWO_EXTERNAL_REVIEW_AR.md) |
| Z2-20261216-06 | Advances and tax · Codex | Three local fixes | 97 and 23 overlapping backend passes, 234 component checks, 4 final PDFs | Core 10 / 0 / 0 / 18 plus 52 open | 1 deferred | No module rate | [B37–B44](QA_EXECUTION_TRACKER.md#wave-two-06) | Open · hosted checks and approvals pending |
| Z2-20261216-05 | Procurement and history · Codex | Earlier phases revisited | 38 + 5 backend, 4 component checks, 90 repairs | Core 10 / 0 / 0 / 18 plus 52 open | 1 deferred | No module rate | [B29–B36](QA_EXECUTION_TRACKER.md#wave-two-05) | Open · trial exceptions and approvals pending |
| Z2-20261216-04 | Runtime and output · Codex | U04 started | 8/8 backend, 47/47 components, four races | Core 10 / 0 / 0 / 18 plus 52 open | 1 deferred | No module rate | [B22–B28](QA_EXECUTION_TRACKER.md#wave-two-04) | Open · D03 and operator acceptance pending |
| Z2-20261216-03 | Billing and procurement · Codex | 13 partial cases | 93/93 backend, 20/20 components | Core 10 / 0 / 0 / 19 plus 51 open | 1 deferred | No module rate | [B15–B21](QA_EXECUTION_TRACKER.md#wave-two-03) | Open · D03 and operational checks pending |
| {cycle} | owner | pending | 0 | pending | pending | not measured | references | open |
