# Defect register and retest history

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-15 · phase one voucher pilot in progress |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Test runs](QA_EXECUTION_TRACKER.md) · [Defects](DEFECT_REGISTER.md) · [Accounting](ACCOUNTING_VALIDATION_MATRIX.md) · [Integration](INTEGRATION_TEST_MATRIX.md) · [Responsive UI](RESPONSIVE_UI_QA_MATRIX.md) · [Regression](REGRESSION_TEST_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md) · [Data Reset](DATA_RESET_COVERAGE.md)

## Triage

### Phase zero test infrastructure · 14 December 2026

These are test harness findings. The [run history](QA_EXECUTION_TRACKER.md#zero-runs) retains the failures and the [evidence](PHASE_ZERO_AUDIT_RESULTS.md#tests) records the limits. Backend test owner review is pending. No application defect severity or business acceptance follows from these fixes.

| ID | Reproduction and observed failure | Change and verified result |
| --- | --- | --- |
| <a id="test-z01"></a>TEST-Z01 | Z0-04 could not compile the test project. RequiredExecutionBranchMigrationTests referenced a retired migration class twice. | Check the latest migration target and the active EF model. Z0-06 and Z0-10 passed both checks. Historical backfill remains outside this coverage. |
| <a id="test-z02"></a>TEST-Z02 | Z0-05 and Z0-07 reached the depreciation check without an Asset table in three SQLite fixtures. | Create the empty table during common setup. Z0-08 and Z0-10 passed all 32 cases. |
| <a id="test-z03"></a>TEST-Z03 | Both PaymentWriteScope inputs in Z0-07 failed at GetDbConnection before evaluating branch visibility. | Reuse the financial test adapter for the SQL Server lock. Both expected validation results observed in Z0-10. Lock contention remains untested. |

### Runtime observations · cycle 02

| Reference | Evidence | Disposition |
| --- | --- | --- |
| ENV-Z06 | [R12](PHASE_ZERO_AUDIT_RESULTS.md#sessions) · the new test store had no translation baseline. Runtime returned 503 and the ERP displayed its fallback notice. | Resolved locally by catalog import. Include a runtime language read after a fresh schema setup. No hosted conclusion. |
| OBS-Z07 | [R03](PHASE_ZERO_AUDIT_RESULTS.md#public) · initial request to 74 interrupted, two expected 401 responses on retry. [R09](PHASE_ZERO_AUDIT_RESULTS.md#sessions) · slow first local access read. | Open for release owner timing checks. Keep environments separate. No confirmed root cause or performance threshold. |
| OBS-Z08 | [R02](PHASE_ZERO_AUDIT_RESULTS.md#public) · browser blocked 75 over HTTP. Direct HTTP returned 200. | Follow-up recorded in [C03](PHASE_ZERO_AUDIT_RESULTS.md#edge-trial). The original client limitation remains. |

<a id="z0-host"></a>
### Trial follow-up · 14 December 2026

| Reference | Evidence | Action and status |
| --- | --- | --- |
| DEF-Z01 · S3 proposed · frontend release owner | [H06](PHASE_ZERO_AUDIT_RESULTS.md#profile-test) · production build at 88c9d3f1 includes a trial-only HTTP origin for 74. Default selection is HTTPS. | Deferred by the owner on 14 December 2026 for trial use only. H06 remains failed. Separate the profile inputs before a release, rebuild and check the production bundle contains no trial HTTP origin. Confirm runtime selection independently. No source change in this review. |
| OBS-Z07 | [H02–H05](PHASE_ZERO_AUDIT_RESULTS.md#host-login) · first reads took 33 s and 28 s, then 0.7 s and 1.1 s. | Investigate first-request latency with hosting metrics. No causal diagnosis yet. |
| OBS-Z08 | The HTTP ERP API served authenticated reads. HTTPS on 74 and 75 reset the connection. | [C03](PHASE_ZERO_AUDIT_RESULTS.md#edge-trial) passed on Edge InPrivate with 17 branches and a stable reload. Managed Chrome and in-app HTTP navigation remained blocked. |
| ENV-02 | [H01](PHASE_ZERO_AUDIT_RESULTS.md#hosted) · three separate trial catalogs, shared base connection defaults between profiles. | Trial use confirmed. Production work deferred on 14 December 2026. Release and data owners must verify independent destinations and recovery before a production transition. |

<a id="voucher-triage"></a>
### Phase one · Z1-20261214-01 · 14 December 2026

[Attempts](QA_EXECUTION_TRACKER.md#voucher-runs) · All three items remain open for review. The original test results are retained. No application defect severity has been assigned.

| ID and owner | Reproduction and observation | Next evidence required |
| --- | --- | --- |
| ENV-V01 · Backend test owner | [V01 and V09](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#automation). PaymentListTests failed 9/9. Line 44 returned empty salary results twice, line 109 missed key 71 for six purposes and line 146 returned 0 instead of 2 for the inclusive range. The separate run with an explicit branch snapshot passed all nine. | Verify the intended request scope in the standard fixture. Re-run both allowed and restricted branches in the original project. |
| ENV-V02 · Backend test owner | PaymentSupplierAllocationTests line 66 returned NotFound, then PaymentSupplierAllocationUnavailable with diagnostic scope. [SQL service comparison](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#allocation) allocated 7 of 25 correctly. | Compare the same non-admin scope and journal ownership data on both providers. Inspect BranchScopeRegistry lines 201–223 and 547–560. Re-run the original test. |
| OBS-V03 · Treasury | [V04](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#methods). Standalone Payment refused Cheque. ContactReceipt accepted it without an instrument and reduced the open amount from 100 to 40. | Confirm the approved recognition point and ownership for incoming cheques. Compare maturity and return with A07 before classifying. |

<a id="wave-one-follow-up"></a>
### Phase one · Z1-20261214-02 · 14 December 2026

[Run log](QA_EXECUTION_TRACKER.md#wave-one-follow-up) · Diagnostics used synthetic scopes outside the original project. Keep each baseline failure until the original test is green. No source changes or production decisions.

| Reference | Evidence and impact | Owner and retest |
| --- | --- | --- |
| ENV-V01 · 9 failures | [Payment list](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#branch-check). Fresh rows already contain branch 10. Populating request scope alone restored 9/9. | Backend QA · initialize the principal and branch through the normal access service, retain restricted branch controls. |
| ENV-V02 · 1 failure | [Allocation](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#branch-check). In-memory restricted scope saw zero of seven lines and zero ownership edges. SQL saw both payment lines, rejected the other branch and returned 18 available. | Backend QA · use a relational branch projection for the test. No evidence supporting changes to historic data. |
| OBS-V03 · policy conflict | [Two recognition paths](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-check). Pending PDC has no entry, maturity credits customer. A standalone cheque receipt can credit immediately. | Treasury / Finance · [D17](BUSINESS_RULES_DECISION_REGISTER.md#d17). Resolve A07 before grading. |
| OBS-V04 · cancellation | [Batch reversal](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-check). R58 became selectable again but remained blocked for Void. Cash R57 could be voided after reversal. | Treasury · [D18](BUSINESS_RULES_DECISION_REGISTER.md#d18). Check historical protection and re-settlement separately. |
| ENV-V05 · 1 failure | [Reapproval](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). Test enabled a policy with zero levels. With a level the stale version was rejected and current version accepted. | Approval owner · retain a separate zero-level test and check real editor validation. |
| ENV-V06 · 1 failure | [Outgoing cheque](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-check). Missing account hierarchy. Temporary classified fixture passed. | Banking QA · supply the complete ledger classification and retain a negative control. |
| ENV-V07 · 2 failures | [Collection reports](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). Restricted scope could see one receipt and one payment but zero of eight lines. | Reporting QA · [V29 on SQL](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#branch-reports) returned isolated net amounts of 90 and 810 with the correct options. Re-run the original tests with relational ownership evidence. |
| ENV-V08 · 1 failure | [Accrual preview](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). Base currency visibility changed from zero to one after loading access. Temporary rerun passed. | Backend QA · initialize access before preparation and re-run the standard selection. |
| UI-V01 · intermittent | [Debit Note](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). Zero panel height at 400 px in both types on first combined run. Isolated 5/5 and repeat 314/314 passed. | Frontend QA · [12 measurements](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#route-layout) passed after a render frame. Check timing and the full shell on devices. |

The [rounding control](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variant-follow-up) placed the extra cent on the first equal weight. Confirm the function used by each document before treating the conditional last-line example as binding.

<a id="banking-review"></a>
### Phase one · Z1-20261215-04 · 15 December 2026

[Run history](QA_EXECUTION_TRACKER.md#wave-one-banking) · All findings remain open. Keep financial sign-off pending for the affected paths.

| Reference | Evidence and impact | Owner and retest |
| --- | --- | --- |
| OBS-V03 · cheque recognition | [Incoming controls](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates) confirmed no entry at pending and one posting on maturity. R210 used the independent receipt path. | Treasury and Finance · [D17](BUSINESS_RULES_DECISION_REGISTER.md#d17). Reconcile the two paths to the agreed recognition date and owner. |
| OBS-V04 · historical card lock | [Batch replacement](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#card-replay) succeeded. Restoring the old batch during replacement failed. Original receipts remained locked after the last release. | Treasury · [D18](BUSINESS_RULES_DECISION_REGISTER.md#d18). Distinguish eligibility for a new settlement from the right to cancel the source. |
| OBS-V09 · cheque chronology | [Single and bulk](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates) accepted maturity before instrument date on both sides. An earlier reporting cutoff can include the posting. | Finance and Banking · [D19](BUSINESS_RULES_DECISION_REGISTER.md#d19). Confirm exceptions, test before, on and after the boundary, including month-end. |
| OBS-V10 · sale after return | [Synthetic link](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#sale-return) left a sale Closed with 100 due. Direct receipt Void reopened the comparison sale. | Sales and Treasury · confirm whether historical links are supported. Retest through a fully invoiced and settled sale before classifying the live impact. |
| OBS-V11 · card net | [Commission snapshot](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-match) used 5% tax on fees. A 0% batch produced 97 against receipt net 96.85. The 5% control matched. | Finance · [D20](BUSINESS_RULES_DECISION_REGISTER.md#d20). Establish which net to display and reconcile when rates differ. |

### Product triage

| Severity | Examples | Disposition |
| --- | --- | --- |
| S1 · Critical | Cross-company disclosure, lost data, duplicate financial effect, incorrect posted balance or unauthorized destructive effect | Stop the affected cycle. Notify the business and engineering owners. Require verified correction and independent reconciliation. |
| S2 · High | Blocked login or posting, incorrect entitlement, inaccessible required action, failed registration recovery | Block affected acceptance and identify the dependent screens. Recheck the complete user path. |
| S3 · Medium | Incorrect filter restoration or noncritical layout fault with a verified workaround | Fix and retest or record accountable owner, impact, workaround, expiry and explicit deferral. |
| S4 · Low | Cosmetic or wording issue without functional impact | Schedule a fix or record the same deferral evidence. |

Proposed release treatment is subject to [owner acceptance](QA_ACCEPTANCE_CRITERIA.md). Classify by observed impact. A missing ruling belongs in the [decision register](BUSINESS_RULES_DECISION_REGISTER.md). An unavailable fixture blocks a run without inventing a product bug.

## Carried dependencies

See the [dependency register](EXECUTION_READINESS.md#dependencies) before opening a product defect. ENV-01 records the test-project repair and retest. Link a reproduced failure to its own run, current revision and owner. Keep a pending fixture, policy decision or unavailable test harness distinct from a confirmed application defect. Use [source-qualified historical IDs](VOUCHER_QA_VARIANTS.md#history-map).

## Active defects

No new product failures have been observed by running this documentation package. Existing concerns remain in their source reviews. Reproduce the [advance replay risk](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) with [T38](END_TO_END_TEST_SCENARIOS.md#t38) and check the reported login and data failure paths with [I02](INTEGRATION_TEST_MATRIX.md#i02)–[I04](INTEGRATION_TEST_MATRIX.md#i04). Do not assign a pass or close an existing finding from this note.

Copy the schema row for each confirmed finding. Give each ID a stable anchor such as `def-0001`. Link the failing attempt in both directions and group duplicates under the original ID.

| Defect ID | Run and case | Severity and scope | Reproduction and evidence | Expected vs actual | Owner and target build | State and disposition |
| --- | --- | --- | --- | --- | --- | --- |
| DEF-{number} | run + variant | severity, affected consumers | fixture, steps, sanitized link | measurable difference | assignee and revision | state, date, reason |

## Lifecycle

Open → Triaged → In progress → Ready for retest → Verified → Closed. A failed retest returns to Reopened. Deferred and Duplicate require a reason and an owner or parent ID. Deferred issues remain visible. A code change alone is never a verified fix.

| Defect | Original run | Fix build | Retest and regression run IDs | Evidence and residual risk | Verifier and date | Outcome |
| --- | --- | --- | --- | --- | --- | --- |
| DEF-{number} | failed attempt | revision | new attempts and selected packs | links | independent reviewer | Verified or Reopened |

Retest with the original data shape, permissions, language and environment. Retain the first failure. Verify rollback, denial and repeated action as applicable. Close only when the original case and dependent regression checks pass and the responsible reviewer accepts the evidence.

<a id="fixes-05"></a>
## Cycle 05 · implementation retest

[Results](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) · [Decisions](BUSINESS_RULES_DECISION_REGISTER.md#d17) · [Runs](QA_EXECUTION_TRACKER.md#wave-one-fixes)

| Finding | Implementation and retest | Disposition |
| --- | --- | --- |
| ENV-V01, V02, V05–V08 | Corrected request context, test ownership SQL, bank hierarchy and approval level. All 15 prior failures passed in V42. | Local retest passed. Independent review pending. |
| OBS-V03, V09 | V43 blocked independent cheque-funded drafts and premature dates on both sides. Same-day and later actions succeeded. | Local retest passed. |
| OBS-V10 | In V43 the historically linked sale reopened after return. No new sales link is inferred when a cheque lacks one. | Synthetic control passed. Live provenance review pending. |
| OBS-V04, V11 | V44 blocked active settlements and restored source cancellation after release. Matched 97 and 96.85 at 0% and 5%. | Local retest passed. |
| FIN-V12 · inactive center | [V51](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#centers-05) reproduced effective entries on disabled account defaults. Validate the resolved center on save and approval. Blocked both inactive defaults and a center disabled after draft. Active controls posted once. | Local retest passed. Finance review pending. D06 precedence change deferred by owner. |
| UI-V01 and UI-V13 · test timing | [V52](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#review-05) synchronized Debit Note tab measurements and stabilized the journal account fixture. Original geometry assertions retained. | 337/337 passed. Real device verification pending. |

<a id="retest-06"></a>
## Cycle 06 · browser and statement retest

[Reproduction, evidence and limits](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) · [Attempts](QA_EXECUTION_TRACKER.md#wave-one-live)

| Finding | Reproduction and change | Retest |
| --- | --- | --- |
| UI-V14 · Receipt currency requests | Missing conversion permission caused repeated 403s. Passed the active operation to the currency component. | V53 · zero denied preview requests. Missing partner permission also suppressed the partner lookup. Save blocked until authorized. R261 saved once. |
| UI-V15 · Receipt approval tab | A completed decision removed the active panel. Preserved its refresh and cleared stale state on a different record. | V55 · R258 and P228 returned to Details after showing one decision. |
| UI-V16 · Language switch | Localized lookup refresh was treated as loss of document access. Separated editor invalidation and lookup reset. | V57 · saved R260, P228 and a draft retained context. Branch and session guards still covered. |
| UI-V01 · recurring fixture issue | Two failures on the constrained Debit Note test host. Stabilized the intended flex height. The separate missing-choices warning disappeared after adding the missing QA settings row. | V56 · 12 viewport cases, 365/365 final scoped checks. |
| FIN-V17 · Supplier Outstanding | A November bill with 40 due was absent from December Outstanding. The December ledger correctly carried 40 credit. | V59 · reproduced. [D21](BUSINESS_RULES_DECISION_REGISTER.md#d21) confirmed. See [retest](#retest-07). |

<a id="retest-07"></a>
## Supplier and performance retest · 15 December

[Local evidence and limits](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) · [Attempts](QA_EXECUTION_TRACKER.md#wave-one-cutoff)

| Finding | Reproduction and correction | Disposition |
| --- | --- | --- |
| FIN-V17 · Supplier Outstanding | Apply cutoff to prior bills and their allocations. Preserve each source credit and show its residual in the running balance. | V60–V61 passed locally. December now shows 40 due, including when there is no movement in the selected period. |
| PERF-V18 · Ledger opening | An ordinary month request grouped currency proof for 90,000 earlier lines. Restrict that work to requests for currency sections. | V63 improved, balances unchanged. One initial 5,525 ms observation exceeds the proposed 5 s budget. Repeat on target hardware under D12. |
| PERF-V19 · Receipt export | 16,370 ms for 100 pages without linked journals. Skip inapplicable policy lookups for those rows only. | V64 retest took 4,081 ms for database-backed service reads. Output matched. Measure mixed linked journals, network and end-to-end p95 before performance acceptance. |

<a id="retest-08"></a>
## Recovery and branch controls · 15 December

[Evidence](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) · [Run IDs](QA_EXECUTION_TRACKER.md#wave-one-recovery)

| Finding | Reproduction and change | Disposition |
| --- | --- | --- |
| UI-V20 · Receipt payment method choices | A branch 1 operator saw a branch 2 payment method rejected by the receipt writer. Reused the existing method option contract, restricted branch-specific receipt lookups to visible branches and filtered the editor to its selected branch. Historical display retained. | V70 and V72 · scoped tests and authenticated Chrome retest passed. The editor saw Funding and Card QA only. Verify saved historical documents on the acceptance build. |
| PERF-V18 · Concurrent load | The last annual read timed out under overlapping local work. Repeated with two authorized branches and the original timeout. | V69 · all 12 repeat balances matched. Retain the timeout and slow annual observations as risk evidence. D12 timings are indicative only. |
| Fixture · T27 | First attempt used branch 1 mapping subtype for the newly created branch 2 test method. | V68 · corrected only the synthetic mapping and reran with distinct references. No application data repair. |

<a id="retest-09"></a>
## Mobile layout and ledger diagnostics · 15 December 2026

[Cycle 09](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-09) · [V74–V78](QA_EXECUTION_TRACKER.md#wave-one-devices) · QA review on Angular 88c9d3f1 with local changes. No product fix applied.

| Finding | Reproduction and effect | Owner and disposition |
| --- | --- | --- |
| UI-V21 · S2 · Required row actions | V76 · Open Receipt, Payment or CustomerDeposit at 667×375, collapse filters and try the first action. The inner viewport reaches 0 px. At 844×390 it is 28 px. The action cannot be tapped. [Capture](evidence/Z1-20261215-09/rregister-scroll-ar-667-dark.png) | Frontend shared list and table owners · Open. Restore vertical access in short windows. Retest row actions, pager, drawer, filters and keyboard focus before acceptance. |
| UI-V22 · S2 · Supplier bill inaccessible | V77 · Retrieve Outstanding for QA Supplier. The 40 bill arrives but the table body is clipped at 320×640, 375×812, 667×375 and 844×390. [Capture](evidence/Z1-20261215-09/statement-ar-320-dark.png) | Frontend report shell and supplier statement owners · Open. Retest the actual row, totals, ledger tab, print and export in both languages. |
| PERF-V18 · Follow-up | V78 · 24 unchanged calls and 7 comparison reads reconciled. The 100,000-line activity read used millions of logical reads. No timeout on repeat. | Backend reports and database owners · Open. Exact cause of the original timeout remains unknown. Capture waits and plan during recurrence. D12 is indicative. |

<a id="retest-10"></a>
## Z1-20261215-10 · Retest of the two mobile findings and PF04

[Original reproduction](#retest-09) · [V79–V83](QA_EXECUTION_TRACKER.md#wave-one-layout) · [Detailed results](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10)

| Finding | Retest evidence | Current disposition |
| --- | --- | --- |
| UI-V21 · S2 | 83 and 70 px inner table heights in short landscape. All 27 taps opened a menu. Focus, drawer and page-size checks passed in both directions. | Fixed and retested locally. Verify on the acceptance device before closure. |
| UI-V22 · S2 | First cell reached at all seven diagnostic sizes and 12 bilingual observations. Ledger, advance tax tab, eight workbook and eight print media checks. | Fixed and retested locally. Physical device and native output acceptance pending. |
| PERF-V18 | Intermediate memory grant wait reached 29.7 s. Last error −2 in rollback. 48/48 final calls reconciled with the original 30 s command timeout. | Monitor. Original cause unconfirmed. Repeat under comparable memory pressure. D12 remains indicative. |

<a id="retest-11"></a>
## Z1-20261215-11 · Expanded regression and performance follow-up

[Cycle 11](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-11) · [V84–V87](QA_EXECUTION_TRACKER.md#wave-one-regression) · [Earlier mobile retests](#retest-10)

| Finding | Evidence | Owner and disposition |
| --- | --- | --- |
| PERF-V18 · Follow-up | [32 calls](evidence/Z1-20261215-11/grants.csv), all balances matched, no timeout. Six original-amount monthly reads exceeded five seconds. The slowest opening reader took 14.081 s with a 1 percent query grant limit. | Reporting and database owners · Monitor under representative load. The controlled limit does not establish the cause of the earlier timeout. |
| TEST-V23 · Fleet catalogue checks | 16 additional failures. The tests expected one permission per entity, but approved document operations add grants. A separate key-specific diagnostic succeeded. | Fleet and permission test owners · Open. Preserve the action, grant and deny checks. Do not count the external diagnostic as a repository pass. |
| TEST-V24 · Conditional bill permission | Global graph assertion fails on Bill.View and Bill.Allocate. The [four runtime authorization cases](evidence/Z1-20261215-11/catalog.txt) matched. | Permissions and supplier payment owners · Open. Distinguish the request-specific read from required assignment dependencies while preserving detection of genuine cycles. |

<a id="retest-12"></a>
## Z1-20261215-12 · Focused retests

[Original failures](#retest-11) · [Cycle 12](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-12) · [Matched test names](evidence/Z1-20261215-12/retest.csv)

| Finding | New evidence | Disposition |
| --- | --- | --- |
| TEST-V23 | All 16 driver, NRM and collection checks passed after identifying the requested assignable option by key. | Local test correction verified. |
| TEST-V24 | The graph validates all grant targets and separates the single bill capacity filter from assignment traversal. One prior failure and six new tests passed. [Request matrix](evidence/Z1-20261215-12/bill-filter.txt) | Local test correction verified. Runtime grants unchanged. |
| TEST-V25 | All nine reset endpoints preserved the baseline permission options. TenantAdmin and three ordering checks passed too. | Local test correction verified, 13/13. |
| DR-V26 | [Model preview](DATA_RESET_COVERAGE.md#voucher-ownership-12) includes payment settings in transactions, distinguishes approval policy from assignments, and flags an indirect receipt child. | Data owner review pending. No reset or observed deletion. Verify the intended retention rules before any execution. |
