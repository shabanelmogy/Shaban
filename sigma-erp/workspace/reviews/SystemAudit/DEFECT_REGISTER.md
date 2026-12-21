# Defect register and retest history

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-16 · phase two started, phase one awaiting independent acceptance |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Test runs](QA_EXECUTION_TRACKER.md) · [Defects](DEFECT_REGISTER.md) · [Accounting](ACCOUNTING_VALIDATION_MATRIX.md) · [Integration](INTEGRATION_TEST_MATRIX.md) · [Responsive UI](RESPONSIVE_UI_QA_MATRIX.md) · [Regression](REGRESSION_TEST_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md) · [Data Reset](DATA_RESET_COVERAGE.md)

## Triage

### Phase four · 19 December 2026

| ID | Observation | Retest and disposition |
|---|---|---|
| <a id="z4-ui05"></a>Z4-UI05 | Workshop Vehicles in branch 2 showed 15 rows for three distinct vehicles. A visible movement pointing at an inaccessible vehicle could also break the SQL projection. | Select the latest visible visit by date and ID per accessible vehicle before grid filters and paging. Reuse current status ordering. [Local SQL regression](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-grid-37) passed. Retest the served build with restricted roles. |
| <a id="z4-ui04"></a>Z4-UI04 | Clearing the trip date range showed five rows in branch 2. Returning from a July detail reset the range to December and left one row. | Preserve dateRange=all in list navigation only. Defaults and explicit dates tested with [14 passing trip checks](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#fleet-and-trips-36). Hosted retest after deployment remains open. |
| <a id="z4-ui03"></a>Z4-UI03 | Opening a receipt from equipment delivery invoices could change the close-disabled binding during the first Angular check and raise NG0100. | Bind the button to the child instance in the same view. The event handler still guards a pending write. Both owner-lifetime cases and the [focused Chrome suites](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) passed locally. Hosted retest pending. |
| <a id="z4-hist35"></a>Z4-HIST35 | Five historical header-only limousine invoices resolve to New trips without a branch. Three customer IDs differ. Four positive fares disagree with the simple fully billed flag check. One pair is zero. | [Trial evidence](DATA_CORRECTION_REGISTER.md#operations-history-35) is read-only for these documents. Review the legacy sources before altering linked data. Current T42 rejects cancelled and incomplete inputs. |
| <a id="z4-ui01"></a>Z4-UI01 | Initial item access and permission recovery could trigger duplicate lookup or approval reads. | Seed access state in ngOnInit and coordinate approval reload with the access revision. [Angular suite](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#runs) passed locally. |
| <a id="z4-ui02"></a>Z4-UI02 | An inactive branch could be offered on a new issue when listed as writable. | Disable the inactive option. Preserve the recorded branch in read-only mode. [Component tests](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#runs) passed. |
| <a id="z4-access01"></a>Z4-ACCESS01 | An unfiltered open-job subquery removed the branch filter from the composed issue projection. Page rows could exceed the authorized count. | Reused scoped jobs for list, detail and approval. [Branch visibility retest](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#access-retest) passed locally. |
| <a id="z4-grn01"></a>Z4-GRN01 | Editing receipt notes cleared the saved instruction to create a job issue at approval. | Preserved the create-only flag through validation and mapping and reloaded it in the editor. [SQL and Angular retest](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-edit) passed locally. |
| <a id="z4-grn02"></a>Z4-GRN02 | The company preference was unused in the new receipt editor. Clearing Issue to Job could still send a hidden job ID. | [Create default and payload](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-preference) corrected locally. The server still uses the document choice. Hosted verification pending. |
| <a id="z4-data01"></a>Z4-DATA01 | Unassigned movements, negative balances, missing units and unmatched returns. | [Baseline](DATA_CORRECTION_REGISTER.md#sc12-dec19) · [earlier rehearsal](DATA_CORRECTION_REGISTER.md#sc12-demo-rehearsal) · [catalogue](DATA_CORRECTION_REGISTER.md#sc12-catalog-repair). Resolved for hosted demo 1007 in [Z4-48](DATA_CORRECTION_REGISTER.md#demo-48). 30 rows soft-deleted, 17/17 unit references match, 29/29 cards have active branches and units. No negative balance across [11 branch events](evidence/Z4-20261220-48/history.csv). Valuation remains separate. |
| <a id="z4-val01"></a>Z4-VAL01 | A posted supplier bill debited stock by 65 while the report showed zero. Branch values also fell by 75 in aggregate during an internal transfer. | [Posted bill](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation) · [opening cost](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#valuation) · [transfer](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#transfer-valuation). [Independent replay](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#cost-model) compared alternatives only. [Z4-32](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-demo-rehearsal) reproduced zero value for 21 units after three bills. Original and current return cost differ by 10 in the model. [Z4-48](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-48) confirmed nine units valued at zero without opening cost. [Z4-49](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-49) reproduced branch changes of −375, −75, 0 and +75 with unchanged company value. Owner approved [D26](BUSINESS_RULES_DECISION_REGISTER.md#d26) for reports. [Z4-50](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-50) fixed valuation locally. Hosted acceptance and posting reconciliation remain open. |
| <a id="z4-val02"></a>Z4-VAL02 | Issuing both units and posting the workshop invoice left the stock account debited by 250 at zero units. The two journals contain no cost of sales. | [Z4-18 purchase and workshop posting](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#job-posting). [Z4-19 month and year close](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-close) left the same debit and transferred 300 to retained earnings. Confirm timing and cost destination under [D26](BUSINESS_RULES_DECISION_REGISTER.md#d26) before changing valuation. |
| <a id="z4-val03"></a>Z4-VAL03 | Detailed stock excluded quantities from later opening journals but still included their amounts and quantities in the unit cost. An unchanged six-unit period was repriced from 100 to 200 per unit. | [Z4-25](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#opening-cutoff) limits opening quantities and valuation to the same period end. Summary and undated requests retain the full opening basis. D26 and hosted verification remain open. |
| <a id="z4-ob01"></a>Z4-OB01 | Saving stock openings through the source cleared branch 10 on the generated journal. The original request had no branch field. | [Z4-27](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) retains the linked branch on the header and lines and refuses ambiguous duplicate items. No automatic backfill or default branch. |
| <a id="z4-ob02"></a>Z4-OB02 | After issuing four of five units the source accepted reducing the opening to three. Manual journal void and company reset were already blocked. | [Z4-27](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) checks reductions and removals against available branch quantities under the stock write lock. The check covers the current balance. Historical replay and hosted acceptance remain separate. |
| <a id="z4-ob03"></a>Z4-OB03 | A fresh stock opening could be posted without a branch and the editor could not distinguish two openings of one item. | [Z4-28](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-branches) requires an active writable branch for new rows, preserves saved identities and checks availability per item and branch. Legacy unassigned rows remain unassigned. Local SQL and editor coverage only. |
| <a id="z4-ob04"></a>Z4-OB04 | A later receipt or a subsequent issue void allowed a stock opening reduction that made an earlier branch day negative. The detailed report reproduced −1 on 5 December. | [Z4-29](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-history) checks daily closing quantities per item and branch from the affected opening, including dated reversals, before replacing or deleting a row. Local SQL coverage. Intraday ordering and cost restatement remain separate. |
| <a id="z4-ob05"></a>Z4-OB05 | A 16:00 receipt hid a 09:00 shortage on the same day after reducing the opening to three units. | [Z4-30](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) checks every distinct saved timestamp for each affected item and branch. Equal timestamps share a checkpoint because no cross-document sequence is available. |
| <a id="z4-grn30"></a>Z4-GRN30 | Receipt unapproval and final void used the same current-quantity check. Removing an earlier approval could erase the coverage of intervening issues. | [Z4-30](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) checks the receipt from its original approval time for unapproval. A dated void still reverses at cancellation time. Both recheck the source and current stock on write. |
| <a id="z4-veh01"></a>Z4-VEH01 | A workshop invoice line named a vehicle but the posted revenue line had no vehicle. The vehicle summary showed 0 instead of 300. | [Z4-19](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-close) now copies the charge vehicle to its revenue leg. SQL summary and detail agree. No prior vouchers rewritten. |
| <a id="z4-jv01"></a>Z4-JV01 | Rebuilding the draft miscellaneous invoice journal after an intermediate save detached archived lines and triggered a branch denial. | [Z4-19](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-close) rebuilds live rows in one save. Three workshop draft edits preserved the journal, branch and historical deletion times. Hosted acceptance pending. |
| <a id="z4-ret01"></a>Z4-RET01 | A future issue could qualify an earlier return, hide an intermediate quantity deficit or allow cancellation of the only issue covering a return on its date. | [Z4-20](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-dates) checks the issue prerequisite on the document day and the daily outstanding quantity for approval and issue cancellation. No historical rewrite or cost allocation. |
| <a id="z4-ret02"></a>Z4-RET02 | The returns report could select a future-dated issue approved earlier or a zero-quantity line. The inferred header could also be mistaken for an exact cost source. | [Z4-21](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-source) filters out both invalid candidates and clarifies the column. Legacy rows without saved links still lack exact allocations. See the [cost alternatives](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#return-source). |
| <a id="z4-ret03"></a>Z4-RET03 | An edit could erase a saved split, request create access or hide an eligible issue when the issue and return shared an ID. | [Z4-22](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-source-links) preserves allocated quantities by line, uses the update endpoint for edits and excludes the current return only from prior returns. Split edits, read-back and approval passed locally. D26 and hosted verification remain open. |
| <a id="z4-ret04"></a>Z4-RET04 | At 390 px the return allocation button and then the source quantity inputs fell outside the viewport in both directions. | [Z4-23](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-ui) stacks the editable row in a narrow pane and removes the empty unit column in the return picker. Hosted and physical checks remain open. |
| <a id="z4-ret05"></a>Z4-RET05 | The source picker could offer an exhausted issue or overstate each line when prior returns had no saved links. This also hid the only valid automatic choice. | [Z4-24](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-legacy) limits each line by the daily surplus from its issue date. The server still validates shared capacity across the whole allocation. No historical assignments. Hosted verification pending. |
| TEST-Z4-01 | Stale fixtures failed before several workshop and inventory assertions. | [Test setup and attempts](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#runs). Added relational defaults for numeric and enum columns in the isolated SQL fixture. Z4-20261219-06 passed 15/15. No server business rule changed. |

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

<a id="wave-two-01"></a>
## Phase two · Z2-20261216-01

[Run history](QA_EXECUTION_TRACKER.md#wave-two-01) · [Case evidence](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · All six were open at the end of cycle 01. See [cycle 02](#wave-two-02) and [cycle 03](#wave-two-03) for subsequent decisions. Priorities below apply to the test or acceptance impact. No production failure or posted misstatement has been established.

| Finding and priority | Evidence and diagnosis | Required retest and owner |
| --- | --- | --- |
| B-01 · S2 · Report evidence | B01 failed 3 of 6 InvoiceSaleReportTests. Both contact variants expected credit −20 and debit +5 with revenue −15. The missing original amount case expected a controlled refusal. All three threw “Nullable object must have a value” during EF InMemory materialization at SalesReportsService.InvoiceSaleRead.cs line 61. InvoiceSaleSources.cs lines 50–83 include optional joins. SQL translation passed. The exact nullable expression and relational impact remain unverified. | Reporting and QA to isolate missing agreement and vehicle joins on a relational fixture, then verify totals, currency refusal and both contacts. |
| B-02 · S3 · Rental fixture | B01 RentalWave2AuditTests.cs line 591 expected a manual 4200 fallback. Master 85 lacks QuotationId. RentalAgreementService.cs line 2722 rejects it with RentalAgreementMasterPriceSourceInvalid. The separate signed price guard passed. | Rental QA to test missing quotation as rejection and use a matching approved quotation line for success. Keep the [signed price rule](../Rental/RENTAL_PRICE_AND_PAYER_SETTLEMENT_CONTRACT_FREEZE.md). |
| B-03 · S3 · Supplier receipt fixture | Both SupplierReceipt and AdvanceReceipt variants stopped in SeedSupplierReceiptTargetsAsync before calling the reader. PaymentApprovalLog.CreatedBy was missing after seeding the approval lifecycle. The expected due of 60 on 100 with 40 allocated remains untested here. | Finance QA to populate audit metadata in the test fixture and recheck both variants with branch and approval exclusions. |
| B-04 · S2 · Blocked purchase test build | B03 generated 26 TS2322 and 12 TS2345 diagnostics in [five files](evidence/Z2-20261216-01/compile.csv). Numeric inputs and expected values conflict with string-valued money contracts, including unitPrice and discount. No tests ran in B03. | Procurement UI QA to verify the contracts, update fixture types and expected values where justified and run all 65 files. Retain exact decimal assertions. |
| B-05 · S2 · Embedded order | B04 and B05 both failed lease-quotation-source-access.spec.ts lines 269 and 336. Actor replacement gave two cancellation notifications instead of one. canAddDocument remained false after media grants. The component merges cancellation signals and also requires editability. The exact trigger needs isolation. | Purchase UI owner to distinguish notification count from stale publication, and source readiness from media permission. Repeat both cases before and after source load. No unauthorized write demonstrated. |
| B-06 · S2 · Conflicting void rules | The [earlier policy](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md) retains charge consumption after void. InvoiceActionService.cs lines 643–644 and 698–710 release the charge and fine on rental void. This is a source discrepancy. B06 only tested unconsumed events. | Billing and Finance to reconcile the effective rule, then test void versus unapprove, reversal history and single reissue. No change to source or historical data. |

<a id="wave-two-02"></a>
## Phase two · Z2-20261216-02

[Run ledger](QA_EXECUTION_TRACKER.md#wave-two-02) · [Fixes and evidence](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-02) · 16 December 2026. Local results only. The original failed attempts above remain the baseline.

| Finding | Retest | Disposition |
| --- | --- | --- |
| B-01 | B07 reproduced the error on SQLite. B08 and B10 checked original amounts, missing evidence and both optional agreement paths. | Local fix verified. Real SQL Server execution remains pending. |
| B-02 | B08 and B10 checked rejection without a quotation and 3900 on the approved line. | Fixture corrected. Pricing unchanged. |
| B-03 | B08 and B10 returned 60 for both supplier receipt variants. | Fixture corrected. No change to approval or balances. |
| B-04 | B11 and B12 compiled the five purchase specs and ran them with the original selection. | Local fix verified. |
| B-05 | B11 and B12 observed one cancellation, a closed subscription and media readiness only after source completion. | Local fix verified. |
| B-06 | B09 and B10 distinguished the retained unapproved charge from the released voided charge. B14 reissued once and rejected a replay. | Open for Billing and Finance to confirm whether void should release the source. Current behavior preserved. |
| B-07 · S2 · Unsaved order | B11 exposed a lost dirty flag before save and after capacity rejection. B11 final and B12 retained both the quantity and dirty state. | Local fix verified. Check the browser exit prompt during device testing. |

<a id="wave-two-03"></a>
## Phase two · Z2-20261216-03

[Run ledger](QA_EXECUTION_TRACKER.md#wave-two-03) · [Case evidence](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 December 2026

| Finding | Reproduction and retest | Disposition |
| --- | --- | --- |
| B-06 · Rental void | Owner confirmed release of periods and charges on eligible void. A new invoice consumed the released period once. The original flagged journal and item history remained. Unapproval kept charge consumption. | Decision resolved. Updated contracts and guide. No invoice runtime change or retrospective rewrite. |
| B-08 · S2 · Payables · Pending debit note | A pending 30 on a bill of 42 was ignored in both Allocation and Allocate Supplier Debit. Each accepted a stale request for 42 in isolation. This could consume the reserved balance and obstruct note approval. The shared pending-note query now limits both workflows to 12. Stale saves returned 409, with no link. After applying 12, releasing the hold allowed the final 30. | Local correction verified in both directions. Check concurrent edits on SQL Server and the amount shown to each operator before acceptance. No live financial loss established. |

<a id="wave-two-04"></a>
## Phase two · Z2-20261216-04

[Run ledger](QA_EXECUTION_TRACKER.md#wave-two-04) · [Case evidence](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) · 16 December 2026

| Finding | Reproduction | Local retest |
| --- | --- | --- |
| B-09 · S2 · Supplier bill detail | EF failed to translate the optional schedule, even for an ordinary bill. | Scoped plan projection. Four detail reads returned 200 and two effective installments were ordered correctly. |
| B-10 · S2 · Bill editor | The route requested Asset.Lookup but the editor calls AssetType/GetSelect. | Corrected create and edit dependencies. Create loaded with the actual lookup permission. Direct create without it was denied. Edit was checked in source only. |
| B-11 · S3 · Allocation availability | Posted due was fully reserved yet the bill still offered Allocation. | Batched pending amounts now inform CanAllocate. Both reserved bills hid the action while an eligible bill retained it. |
| B-12 · S2 · Landscape | Filters displaced results. Fields shrank to 4–5 pixels and the saved table showed only paging. | Short-screen filter option, scrollable editor and minimum table height restored search, fields, first row and footer. |
| B-13 · S3 · Print | Bill controls appeared on paper and rental dates wrapped within narrow cells. | Suppressed marked controls and applied a landscape page to rental lines. Matching render hashes on both widths. |
| B-14 · S3 · Arabic invoice | Amount and amount plus tax were labelled as quantities. Old database text persisted after compilation. | Corrected the two Arabic keys and verified the release catalog import on the local copy. Existing installations require their matching catalog. |

<a id="wave-two-05"></a>
## Phase two · Z2-20261216-05

[Case evidence](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) · [Attempts](QA_EXECUTION_TRACKER.md#wave-two-05)

| Finding | Reproduction and effect | Local retest |
| --- | --- | --- |
| B-15 · S2 · Goods credit balance | After matching 12 of 30, the return read only the original financial selections. Both reads and filters implied 30 remained while billing correctly offered 18. | Batched live journal links and server filters. Partial, full, deleted and voided matches tested. List and credit view display server balances. No new posting or change to historical selections. |
| B-16 · S2 · Goods return mobile | The container breakpoint did not activate. At 390 px the collection had only 4 px usable width. | Explicit size container and stacked scrollable rows. Final table width 346 px. Desktop and short landscape rechecked. |

[Legacy exceptions](DATA_CORRECTION_REGISTER.md#pending) stay open. A valid independent line branch is not a defect. No application release has been made.

<a id="wave-two-06"></a>
## Phase two · Z2-20261216-06

[Case evidence](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06) · [Attempts](QA_EXECUTION_TRACKER.md#wave-two-06)

| Finding | Reproduction and impact | Local verification |
| --- | --- | --- |
| B-17 · S2 · Wrong advance on navigation | Move from 152 to cancelled 150 and then 148. The reused component showed 152 and could print the wrong values. | Observe route identity, clear details and tab, cancel prior work and guard print. Targeted red/green check and 12 final views. |
| B-18 · S3 · Incorrect lookup guidance | Missing ID or absent journal reference prompted opposite-sign allocation. | Localized lookup and reconciliation messages separated. Both branches tested. Invalid lookup then valid read verified in Chrome. |
| B-19 · S2 · Truncated print description | Receipt number cut short inside a fixed-height field even on A4. | Print-only wrapping. Full descriptions, one page each and matching rasters per invoice on two widths. |

Local fixes await deployment verification. [Historical exceptions](DATA_CORRECTION_REGISTER.md#review-06) remain open.

<a id="wave-two-07"></a>
## Phase two · Z2-20261216-07

[Cases](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [Attempts](QA_EXECUTION_TRACKER.md#wave-two-07)

| Finding | Reproduction and impact | Local verification |
| --- | --- | --- |
| B-20 · S2 · Outstanding quantity omitted | Non-null receipt sum skipped subtraction of physical returns. Order 1 vanished from the outstanding list. | Grouped the sum before subtraction. Draft, approval and credit regression. SQL Server returned 7 received, 3 pending in all modes. |
| B-21 · S2 · Previous return note visible | Opening an invalid return kept the prior note. A pending response could also prevent the new read. | Cancel reads and reset details, tab and form on ID change. Three sizes and a delayed-response test. |
| B-22 · S2 · Cropped receipt status | The eleventh column exceeded portrait width. | Both landscape print captures show the full label. XLSX data matched. |

Hosted retest pending. No deployment in this cycle.

**B-09 hosted follow-up.** The deployed trial still returned HTTP 500 on bill 11 for both detail routes. [The PR service read both successfully](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) against the same trial data. The allocation endpoint showed 500 due. Exclude the detail screen from the demo until a matched deployed build is verified. The initial sign-in 503 cleared on retry. Root cause unconfirmed.

<a id="wave-two-08"></a>
## Phase two · Z2-20261216-08

**B-09 · Hosted retest passed for bill 11.** After deployment both detail endpoints returned 200. The [desktop and mobile views](evidence/Z2-20261216-08/views.csv) displayed the saved amount. The [409 on the allocation chooser](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-08) is consistent with the pending reservation. The demo exclusion for these bill details is lifted. External and financial reviews remain open.

<a id="wave-three-01"></a>
## Phase three · Z3-20261216-01

| Finding | Impact and change | Retest boundary |
|---|---|---|
| O-01 · Block decision | Billing and blacklist decisions diverged in two hosted records. Resolve latest visible blacklist decision first. Warn in quotation and check booking, delivery and extension paths server-side. | Test decision sequence, tenant isolation and refusal to create. Check stale dropdown refresh and return through the hosted UI separately. |
| O-02 · Price change | A new daily tariff could replace the confirmed rent. Use the selected booking rent and validate the unit and vehicle type. | Synthetic booking at 85 per day with current rate 100. Master price and legacy exceptions documented in [policy](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#policy). |
| O-03 · Required files | A contract could start before required documents were attached. Provide an in-memory draft, checklist and typed multipart creation with private uploads and failure cleanup. | Check the service and form gates separately. Real file persistence, concurrent activation and interrupted upload recovery pending. |
| O-04 · Editor state | Vehicle booking link used the wrong filter. Lease cheque reset and driver row changes could lose dirty state. Supplier view and customer option refresh needed access-state handling. | Scoped Angular regression. Screen-size acceptance pending. |
| O-05 · Test harness | Stale permission and lookup fixtures, nullable results and relational report ownership setup affected the baseline. | [Aggregate evidence](evidence/Z3-20261216-01/README.md). Initial failures do not represent distinct product defects. |
| O-06 · Delivery by another employee | The upload ownership check could reject an otherwise valid document when the dispatcher was different from the uploader. Delivery checks the file linked to the authorized agreement within the same tenant. A new claim still requires the uploader. | Temporary private file and missing file, different employee, tenant mismatch and existing delivery scope checks. See the delivery rerun in [evidence](evidence/Z3-20261216-01/README.md). |

[Trial exceptions](DATA_CORRECTION_REGISTER.md#trial-three) remain separate from defect closure.

## Phase three · 17 December · Second cycle

[Reproduction and retests](evidence/Z3-20261217-02/README.md) · [Outstanding cases](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-02)

| ID | Observation | Disposition |
| --- | --- | --- |
| O-07 | Authorized rental editor received 403 on initial pricing snapshot creation. | Fixed locally with reference matching before the parent receives its ID. Denied branch still rejected. |
| O-08 | Duplicate conversion returned a resource key. | Added Arabic and English messages for unavailable booking and customer mismatch. Build passed. Confirm runtime language after deployment. |
| O-09 | Empty charge rows and editor sections inflated printed contracts. The rental rate column could show days. | Filtered empty rows, kept charge terms and printed the rate. Sample retested at two widths. Long notes, physical output and RTL remain open. |
| O-10 | Two displayed lease months span three tariff calendar months. Contractual and billed tax differ for an exempt customer. | Financial presentation review open. No changes to accounting or pricing. |

## Phase three · Third cycle · 17 December

| ID | Finding | Retest |
| --- | --- | --- |
| O-10 | Date-to-date tariff counted a third month and agreement tax ignored customer treatment. | Corrected preview, save and extension inputs. New lease, print and invoices agreed. Existing documents preserved. Financial acceptance remains open. |
| O-11 | A zero-length lease could pass entry but had no billable window. | Reject equality in editor, preview and writer. Used the existing strict bilingual message. |
| O-12 | A January 31 anchor could drift to March 28 or 29 when extending or computing weights. | Both February lengths covered by the [service tests](evidence/Z3-20261217-03/README.md). |

<a id="wave-three-04"></a>
### Phase three · 17 December 2026 · Document access

| ID | Finding | Resolution |
| --- | --- | --- |
| O-13 | Lease documents showed an uploaded flag without a way to inspect the saved file. | Added a private read for a visible agreement and active document type. The dialog uses the existing view and documents grants. [O21](evidence/Z3-20261217-04/README.md) |
| O-14 | Canceling the request after a replacement committed could also cancel cleanup of the superseded file. | Cleanup now runs independently of the request after commit and retains the check for a saved claim. See [O22](evidence/Z3-20261217-04/README.md) for testing limits. |

<a id="wave-three-05"></a>
### Phase three · 17 December 2026 · Quotation and pricing

| ID | Reproduction | Fix and verification |
| --- | --- | --- |
| O-15 | A consumed one-unit source allowed entering a second lease until server validation. | The existing remaining-unit count blocks entry and Save, with localized feedback and Retry. Verified exhausted and recovered states. |
| O-16 | Invoices 155 and 156 showed rate 0 and blank period and plate in the unified list. | Project saved core invoice fields in InvoiceProfiler. Retained source access and paging. Rechecked both rows after posting. |
| O-17 | A five-day rental converted from a three-day reservation retained three daily GPS units. The editor also reused the previous quantity. | Recalculate time-based extras from agreement dates while preserving the booked rent. [Evidence for all three corrections](evidence/Z3-20261217-05/README.md) |

<a id="wave-three-06"></a>
### Z3-20261217-06 · Test reliability and historical review

| ID | Observed | Disposition |
| --- | --- | --- |
| O-18 | Default Angular spec compilation failed in five fixtures. After restoring the branch model import, two stale branch literals surfaced. Two balance sheet scenarios lacked the report grant and the staff timesheet selected actions by position. | Fixed test setup only. Default spec type check and the [529 selected tests](evidence/Z3-20261217-06/README.md) passed without exclusions or a temporary config. |
| O-19 | Of 24 overdue leases, 15 have no selected rent, two have seven and seven have 66 selected rent lines each. None satisfies the one-rent rule. | Open data exception. Retain the stored lines until approved terms identify which ones apply. |
| O-20 | Lease 45 has default dates but a live receipt and balanced posted journal. | Open data exception. Preserve the financial chain. [Record-level review](DATA_CORRECTION_REGISTER.md#trial-three-06) identifies the missing evidence. |

<a id="wave-three-07"></a>
### Z3-20261217-07 · Trial dispositions

| ID | Disposition | Evidence |
| --- | --- | --- |
| O-19 | Resolved for the authorized demonstration set only. One active rent line on each of the 24 contracts. The previous rows remain archived. | [Scope and recovery](DATA_CORRECTION_REGISTER.md#trial-three-07) |
| O-20 | Resolved as synthetic data. Contract 45 spans the deposit receipt date. Both vouchers, both journals and the deposit usage retained their original values. | [Financial comparison](evidence/Z3-20261217-07/README.md) |
| O-21 | Open rounding observation. With a discount of 25, lease 31 showed 918.75 while its two calendar periods summed to 918.76. The demonstration now uses a discount of 20. | Period rounding and header rounding remain separate. No general policy change or retrospective invoice adjustment. Include this example in financial review. |
| O-22 | Open intermittent login observation. Two hosted sign-ins returned 503 during subscription verification, followed by 200. | Record service timing and correlated logs on a cold start before assigning a cause. [Sequence](evidence/Z3-20261217-07/README.md) |

<a id="wave-three-08"></a>
### Z3-20261217-08 · Sign-in and billing follow-up

| ID | Disposition | Remaining verification |
| --- | --- | --- |
| O-21 | Fixed in local tests. The 25 discount now gives 918.75 across the two periods. The saved first-period amount remains intact in the legacy case. [Amounts and journal](evidence/Z3-20261217-08/README.md#billing) | Confirm the lease-level allocation and invoice presentation in independent accounting review. No retroactive rewrite. |
| O-22 | Mitigated in Security and Angular. One bounded retry of the internal read recovered from simulated temporary failures. [Session tests](evidence/Z3-20261217-08/README.md#login) | Open on hosting. Recheck a cold sign-in with the paired build and correlate the duration and outcome of the lookup with site 10. The original upstream cause remains unconfirmed. |

<a id="wave-three-09"></a>
### Z3-20261218-09 · Hosted release verification

| ID | Result | Follow-up |
| --- | --- | --- |
| O-21 | Hosted 24-lease cohort matched both local billing cutoffs. No invoice or journal created. | Keep independent financial acceptance open for the [discount 25 allocation](evidence/Z3-20261217-08/README.md#billing). The hosted discount remains 20. |
| O-22 | The first and subsequent direct sign-ins were successful after deployment. Both browser sizes also opened the list. No 503 in these samples. | Monitor across later idle cycles. First login took 13.402 s and the first filtered list took 27.204 s. No correlated upstream logs to isolate the previous cause. [Timing evidence](evidence/Z3-20261218-09/README.md) |
| O-22 follow-up | A separate first preflight to the ERP API took 26.279 s before the 2.855 s authenticated GET. Both reads returned 24 rows. [Startup review](PHASE_THREE_HALF_STARTUP_RESULTS.md) | [Hosted follow-up](#startup-hosted) reproduced a login failure after rollout. |

<a id="startup-hosted"></a>

## Hosted startup · 18 December 2026

| Finding | Evidence | Status and next check |
| --- | --- | --- |
| O-22 · Sign-in | [ST07](evidence/Z35-20261218-02/README.md) returned 503 after 29.002 s immediately after deployment. Later sign-ins succeeded. | Monitoring after [ST14–ST17](evidence/Z35-20261218-03/README.md). Four successful sign-ins, then four more in [ST19–ST22](evidence/Z35-20261218-04/README.md) without 503. The latest rollout login took 4.352 s. Correlate any recurrence with process and subscription lookup logs. |
| ST08 · Dashboard | Login returned 200 but the dashboard timed out after an ERP read failed. [ST09–ST11](evidence/Z35-20261218-02/README.md) succeeded. Authorization/me took 25.811 s in ST09. | [Retest passed](evidence/Z35-20261218-03/README.md), including simulated connection resets. [ST19–ST22](evidence/Z35-20261218-04/README.md) also completed four dashboards and recovered two injected resets. The original failed request path remains unconfirmed. |
| ST15 · First dashboard latency | The first rollout access took 11.069 s. Both later idle access reads took under 310 ms. Mobile branch and language requests took 23–24 s concurrently and the dashboard took 27.292 s. | Improved in [ST20–ST21](evidence/Z35-20261218-04/README.md) after removing redundant message lookups. Both idle branch reads finished within 261 ms at each width. In [DR04](evidence/Z36-20261218-01/README.md) first access took 19.312 s after rollout and 318 ms in the next session. Monitor first access and language options. No server trace or approved D12 threshold. |

## Phase 3.6 · Date range visibility

| Finding | Evidence | Status |
| --- | --- | --- |
| UI-DR01 · End year clipped | [Job and SalesAgreement](evidence/Z36-20261218-01/README.md) lost 30 px and 20 px respectively at 1366 × 768 with navigation open. | Local layout retest passed on 17 routes. [DR04](evidence/Z36-20261218-01/README.md) passed on three hosted routes. Physical display confirmation remains open. |

## Phase 3.7 · FX settlement preview

| Finding | Evidence | Status |
| --- | --- | --- |
| FX-H01 · Opposite-side allocation missed | In restricted SQLite reads, an allocation owned by an unavailable journal escaped the branch-filtered lookup. Both the legacy header and the opposite detail cases failed before the fix. An authorized source must not be valued again because the opposite journal is unavailable. | Tenant-scoped existence check on already authorized source IDs. Void eligibility uses an independent veto after the scoped read. See [phase 3.7](PHASE_THREE_SEVEN_CURRENCY.md) for retest scope. |
| FX-H02 · Offset contributions | A net prior result of zero can hide earlier gains and losses in separate roles. Replaying the saved contributions preserves both sides and rejects a broken carrying chain or inconsistent historical quote. | [Preview calculations](PHASE_THREE_SEVEN_CURRENCY.md) only. Actual posting, account selection and reversals remain open. |

<a id="fx-dec18"></a>
## FX · Hosted trial · 2026-12-18

| Finding | Initial evidence | Fix and retest |
| --- | --- | --- |
| FX-H03 · S2 | Invoice approval 409 when VAT payable was classified as a payable control. | Restrict exception to the configured partner-free tax leg and exact amount and sign. Same invoice 239 approved on 74. |
| FX-H04 · S2 | Bill approval 500, logs 109 and 110. Generated details were missing from the approval scope. | Registered generated lines before draft save. Approved original bill 13, no duplicate. |
| FX-H05 · S2 | Customer showed five closed rows. Supplier still showed 1689.06 after full settlement. | Updated statement and ageing readers to consume proven dated FX matches. On 74 both reports now show zero open items on 18 December. [Cutoffs and journal IDs](PHASE_THREE_SEVEN_FINANCE_REVIEW_AR.md). |
| FX-H06 · S3 | Chrome printed action labels and pager with customer entries. | Shared dialog print session and conditional controls deployed to 75. Headless check passed, post-fix native output pending. |
| FX-H07 · unclassified | Hosted Excel download was cancelled or timed out in the earlier run and was again unobservable after the 19 December statement retest. | [Local workbook read-back](PHASE_THREE_SEVEN_CURRENCY.md#fx-workbook-19) passed for both actions. Hosted disk download remains open. |
| FX-H08 · S2 | Site 74 rejected the cash account preview with HTTP 400. | Added separate cash replay with explicit account, branch and currency. [Hosted preview, retry and reversal](PHASE_THREE_SEVEN_CURRENCY.md#cash-retest) passed. |
| FX-L09 · S2 | Applying a valuation also blocked later matching of an already posted receipt. | Excluded subsequent end-of-day valuations only when matching an existing receipt. Regression retained 500 units at 27000 with no extra cash posting. |
| FX-H10 · S2 | Cash result rows had zero available height at 1440×675 with filters expanded. | [Hosted retest](PHASE_THREE_SEVEN_CURRENCY.md#cash-cards-hosted) confirmed eight cards and 179 px available after reopening filters. No horizontal overflow at 390, 1366 or 1440. |
| FX-H11 · open | After idle on 19 December, login succeeded but startup showed an API connectivity alert and failed to load saved translations. | Reload restored the lists and preview. Capture the failing request and status during another cold start. No confirmed HTTP 503. |
| FX-H12 · S3 | Bill 14 rejected a one-fils imbalance with a generic rate message. | [Site 74 retest](PHASE_THREE_SEVEN_CURRENCY.md#bank-disposal-hosted) returned the specific 409 before changing the draft. No journal was created. A balanced dated quote later passed. No change in rounding policy. |
| FX-H13 · S3 | Previewing either fully matched hosted pair returned a generic unproven-history error. | [Exact active match check](PHASE_THREE_SEVEN_CURRENCY.md#fx-pair-repeat) added on rejection. Local customer and supplier tests cover partial and complete matching and the void cutoff. |
| FX-H14 · S2 | The first authenticated filtered dashboard read after a 35-second idle period took 25,338 ms while a warm all/all read took 1,069 ms. A second isolated idle run returned all/all in 572 ms and own/rental in 460 ms. No 503 occurred. | Keep [PF09](PHASE_THREE_HALF_STARTUP_RESULTS.md#pf09-browser-19) open for process-level timing and repeated idle samples before changing the cache or query. |
| FX-H15 · S3 | Hosted statement print invocation reached Chrome native print and the Excel click produced no observable file in 30 seconds under automation. | Keep the print, download and physical-device acceptance open. No product change was made from this observation. |
| FX-H16 · S3 | The second isolated idle comparison was fast, but the first run still showed one 25,338 ms filtered read. | Follow-up of FX-H14, not a second incident. Gather process start, dependency and SQL timing during a reproduced slow run before changing dashboard behavior. |

<a id="z4-ui06"></a>
### Z4-UI06 · قصّ آخر عمود في طباعة المخزون

ظهر في إخراج A4 الأفقي من تقارير الصرف والمخزون. احتفظت شارة الحالة بعدم التفاف النص رغم ضيق الخلية. ضُبطت طباعة شارات شبكة المخزون في التنسيق العام للواجهة. [إعادة الاختبار](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-44) بقاعدة محلية فوق الصفحة المستضافة مرّت بالعربية والإنجليزية. يظل التحقق من النسخة المنشورة والطابعة الفعلية مفتوحًا. لا دليل على عطل تنزيل Excel في Chrome المستقل، ولم تُغيّر دورة انتظار إغلاق الطباعة.

<a id="z4-52-performance"></a>
## Z4-20261220-52 · إعادة فحص الأداء بعد النشر

| المعرّف | الملاحظة | الحالة والمتابعة |
|---|---|---|
| O-22 · تسجيل الدخول | بعد نشر المواقع الخمسة، نجح الدخول الأول، واستغرق الدخول بعد خمول 35 ثانية 9,619 مللي ثانية. ظهرت 503 في قراءتين لاحقتين لتقارير الموقع 74 في الدورة الأولى. | مفتوح. اربط أي تكرار بسجلات IIS وبدء العملية وقراءة اشتراك 10. |
| FX-H14 · أول قراءة تقرير | التقرير التفصيلي المستضاف أعاد 503 مرة، ثم استغرق 37,247.6 مللي ثانية قبل أن يستقر عند 1,101 مللي ثانية. قراءة الخمول التالية استغرقت 1,388 مللي ثانية. | مفتوح. قِس الانتظار وSQL وAPI في تشغيل بارد متكرر قبل تغيير الكاش أو الاستعلام. |
| PERF-Z4-52 · SQL الكبير | 10,000 حركة محلية أعادت الملخص في 1,609.6 مللي ثانية والتفصيلي في 5,122.2 مللي ثانية. | Pass محلي فقط. لا يمثل p95 أو أداء الشبكة. |

<a id="z4-53-503"></a>
## Z4-20261220-53 · إعادة فحص 503 بعد إصلاح القراءة المؤقتة

| المعرّف | النتيجة | المتابعة |
|---|---|---|
| O-22 / FX-H14 | لم تظهر 503 في 5 قراءات متتالية أو في دورة بعد خمول 35 ثانية بعد نشر الإصلاح. أول قراءة باردة بقيت بطيئة عند 32.578 ثانية، ثم استقرت القراءات تحت ثانية واحدة. | تخفيف مثبت في العينة، مع إبقاء السبب upstream غير مؤكد حتى تتوفر سجلات IIS وSubscriptionAPI وقياس p95 عبر دورات خمول إضافية. |
| PERF-Z4-53 | الدخول والتقرير بعد الخمول أعادا 200 في 881 و682 مللي ثانية. | متابعة الإقلاع البارد والتصدير والطباعة والجهاز الفعلي. |

الإصلاح لا يلغي الحاجة إلى الاعتماد المالي أو الخارجي ولا يغلق المرحلة الرابعة منفردًا. [الدليل](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-53).

<a id="z4-54-503"></a>
## Z4-20261220-54 · فحص 503 بعد إعادة النشر النهائي

أعاد الفحص بعد نشر الـcommit النهائي 3 قراءات `HTTP 200` دون 503. زمن القراءة الأولى 30.977 ثانية، ثم استقرت القراءتان التاليتان تحت ثانية. يظل O-22 وFX-H14 مخففين في العينة، مع إبقاء سبب upstream وقياس p95 مفتوحين حتى تتوفر سجلات الخادم.

<a id="z5-01"></a>
## المرحلة الخامسة · 20 ديسمبر 2026 · الجولة الأولى

| المعرّف | الدليل والتصنيف | شرط إعادة الاختبار |
|---|---|---|
| Z5-HR01 · أولوية عالية | [T14](PHASE_FIVE_HRM_AUDIT_RESULTS.md#settings) أعاد حفظ ثلاثة خيارات ضبط يوم القطع وأيام المكافأة وسياسة الشهر وخصم الحضور وقوائم بنود الراتب في الذاكرة. | يجب أن يتغير الخيار المختار وحده، مع بقاء الحقول الأخرى بعد إعادة القراءة والتعديل المتزامن. |
| Z5-QA01 · تجهيز الخلفية | توقفت [10 حالات](evidence/Z5-20261220-01/backend.csv) عند بدء معاملة في SiGmaDbContext. لا نتيجة بعد لسلوك المرفقات السبعة أو عمليات الدوام الثلاث. | أعد الحالات على مزوّد يدعم المعاملات، وتحقق من الحفظ والتراجع وعزل الفروع. |
| Z5-QA02 · تجهيز الواجهة | تعطل 18 اختبارًا عند استدعاء setPageLookupLoading و14 عند محاولة الرد على طلب أُلغي في تجهيز تفاصيل الموظف. | طابق بديل خدمة التحميل وتحقق من دورة الطلبات الحية والملغاة قبل إعادة الحالات. |
| Z5-UI03 · الإجازات | فشلت سبع حالات عند قراءة snapshot في LeaveAccessOwner.actorKey أثناء تهيئة الحقول قبل إتاحة access. | افحص تهيئة هوية المستخدم عند فتح الطلب ورفضه وتغير الصلاحية في بناء التطبيق. لم تُثبت الحالة على الاستضافة. |
| Z5-QA04 · افتراضات الاختبار | حالتا الإضافي والخصم تستعملان ترتيبًا قديمًا للإجراءات بعد إضافة حالة الاعتماد. تختبر حالة الدوام الشهر بصيغة يوم كامل لا يقبلها parseMonthValue. | اختر الإجراء بهويته، واختبر الشهر بصيغة YYYY-MM أو تاريخ أداة الاختيار، مع إعادة التحقق من منع الكتابة في فرع القراءة. |

تفاصيل [الحالات الـ42](evidence/Z5-20261220-01/ui.csv) تجمع أول خطأ لكل اختبار مرة واحدة. لا يُستنتج من إخفاق الاختبار تحقق تجاوز للصلاحيات.

### تحديث Z5-02 - 20 ديسمبر 2026

تم إغلاق العيب المحلي Z5-HR01 الخاص بإعادة حفظ الحقول الغائبة من محرر HRM المختصر بعد نجاح HrmSettingEditorTests وPhaseFiveSettingsProbe. يظل التحقق عبر HTTP وقاعدة SQL Server الفعلية مفتوحًا.

<a id="z5-04"></a>
### متابعة المرحلة الخامسة · Z5-04

| المعرّف | النتيجة | الحالة |
|---|---|---|
| Z5-UI04 | أخرجت طباعة التقرير العنوان وحده رغم وجود 37 صفًا في النافذة. أوقفنا التمرير وقت الطباعة. | [نجح محليًا](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-04) على المقاسين باللغتين، وإعادة اختبار النشر مطلوبة. |
| Z5-UI05 | اختفى زر الطباعة في موضع التلميح حتى 620 بكسل. نُقل إلى شريط أفعال النافذة للقسيمة والتقرير. | نجحت الطباعة والإغلاق محليًا عند 390 و1366 بكسل. |
| Z5-UI03 | تعذّر فتح الإجازات من ملفات الرفع السابقة بسبب قراءة الصلاحيات قبل تهيئة الخدمة. | نجح الفتح والتصدير في البناء المعدل. لم تُنشر المعالجة. |
| Z5-QA01 وZ5-QA02 وZ5-QA04 | [إعادة الاختبار](evidence/Z5-20261220-02/README.md) نجحت للمجموعتين 230 و162. | أُغلقت عوائق التجهيز محليًا. |
| Z5-DATA01 | مسودة راتب إجازة بلا مكونات وطلبات بلا تواريخ وفروق إضافي. | [مفتوح للتصحيح](DATA_CORRECTION_REGISTER.md#z5-04). |

<a id="z5-05"></a>
### Z5-05 · تحديث نتائج الديمو والاختبارات

| المعرّف | المتابعة | الحالة |
|---|---|---|
| Z5-DATA01 | [إعادة حساب مسودة الإجازة وإكمال ستة طلبات وتصحيح الافتتاح والإضافي](DATA_CORRECTION_REGISTER.md#z5-05) | نجح فحص المكوّنات والتواريخ والأرصدة. تبقى خمسة سطور بسعر صفر لغياب التعرفة وقت العمل، وملاحظات ديسمبر 2025 وبيانات القرار القديمة. |
| Z5-QA05 | قاعدة الاختبار المؤقتة لم تحسب يوم الحضور ومفتاح الحذف، وسياق قرار الإجازة افتقد خدمة التفويض. | [نجح الاختبار المحلي](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-05) بعد قراءة تعبيرات EF وتوفير مفوّض اختباري لقرار الإجازة. يلزم اختبار الصلاحيات الفعلية بحساب محدود. |

<a id="z5-06"></a>
### Z5-06 · التسوية النهائية

| المعرّف | العيب المؤكد | إعادة الاختبار |
|---|---|---|
| Z5-HR02 | سماح حفظ تسوية خروج بأثر رجعي مع وجود راتب محفوظ لشهر لاحق. | [نجح المنع محليًا](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-06) للمسير الشهري وراتب الإجازة، مع استبعاد النسخ السابقة والمحذوفة والشركات الأخرى. |
| Z5-HR03 | نتيجة الحساب توحي بإتاحة الحفظ عند إلغاء الصرف وبقاء الاستحقاق. | أعاد الحساب حالة مقفلة واستمر رفض الحفظ الفعلي برمز 409. |
| Z5-UI06 | بقيت حقول السياسة قابلة للتغيير عند فتح النسخة المرحّلة في وضع التعديل، رغم منع تنفيذ الحفظ. | نجح القفل عند الفتح وبعد تصفح السجل. بقيت المسودة غير المرحلة قابلة للتصحيح. |

يلزم إعادة التحقق بعد النشر. لا توجد تسوية نهائية محفوظة في [عينة الاستضافة](evidence/Z5-20261220-06/checks.csv).

<a id="z5-07"></a>
### Z5-07 · دورة الراتب وواجهة الدفع

| المعرّف | العيب | الإصلاح والتحقق |
|---|---|---|
| Z5-HR04 | صيغة شهر المسير الصريحة كانت ترجع إلى صيغة تاريخ يومية أثناء الكتابة. | حافظ DatePickerDirective على dateFormat الصريح، ونجح اختبار الشهر ضمن 25/25. |
| Z5-UI07 | نافذة الدفع تحتوي sigma-editor-scroll بارتفاع صفري بعد فتحها من المسير المعتمد. | أُعطي EditorDialog ارتفاعًا مشتركًا محدودًا، وظهرت مدخلات الدفع في المتصفح المحلي على النسخة الجديدة. |

يلزم إعادة الاختبار على النسخة المنشورة قبل الإغلاق.

<a id="z5-08"></a>
### Z5-08 · بيانات ديمو قديمة

كانت بعض حركات الإضافي تحتوي إجمالي ساعات لا يساوي التفصيل أو مبلغًا صفرًا مع ساعات موجبة، وكانت الخصومات المستنفدة ما زالت بحالة غير مكتملة. صححناها في قاعدة التجربة فقط بعد التحقق من عدم وجود مسيرات أو قيود مرتبطة بها. بقي الاعتماد الخارجي مفتوحًا.

<a id="z6-reports"></a>
### المرحلة السادسة · نتائج 21 ديسمبر 2026

| المرجع | ما حدث | النتيجة والإجراء المتبقي |
| --- | --- | --- |
| Z6-01 | رفض MVC طلب الرواتب قبل بلوغ الخدمة عند إنشاء قاموس جديد في كل قراءة | أُصلح محليًا. اجتاز اختبارا الربط. يلزم إعادة الاختبار على الاستضافة |
| Z6-02 | رفض الميزانية في يوم المستخدم التالي ليوم الخادم | تُرسل إزاحة المستخدم ضمن حدود زمنية ويظل التاريخ يومًا تقويميًا. تحقق محليًا وأعد الفحص بعد النشر |
| Z6-03 | إرسال تدفقات بلا فترة صالحة أو دون إعدادات نقدية | حُمي الطلب محليًا. [اكتمل إعداد الديمو](DATA_CORRECTION_REGISTER.md#z6-cash). رغم انعدام الفرق ظلت ثلاثة قيود مختلطة قيد المراجعة |
| Z6-04 | خمس مهل SQL في تصفح المخزون التفصيلي نتيجة تكرار الاستعلامات الفرعية | اجتازت الإعادة دون زيادة المهلة. يلزم قياس النسخة المنشورة |
| Z6-05 | اختلاف مفاتيح اعتماد الليموزين عن عقد الواجهة | عادت الصلاحيات المنفصلة واجتاز اختبار كل إجراء دون منح تلقائي |
| Z6-06 | فشلت حالات من بيئات الذاكرة وتنافست مجموعات SQL على أقفال الشركة | نجحت الإعادات بعد استكمال التجهيز وتجميع اختبارات SQL. لم تتغير أقفال التطبيق أو مهلاته |
| Z6-07 | الإدخال النصي الموسّع للمدة لم يرسل بحث أنشطة الورشة | نجح التقويم على المقاسين. راجع الإدخال اليدوي واللمس على جهاز فعلي |

توضح [نتائج الفحص](evidence/Z6-20261221-05/README.md) حدود كل إعادة. لا يُستنتج عيب مالي من تحذير الحسابات الجذرية غير المربوطة وحده.

<a id="z6-published"></a>
### متابعة عيوب المرحلة السادسة على الديمو

اجتازت Z6-01 وZ6-02 وZ6-03 وZ6-04 إعادة فحص البحث والتصدير على المقاسين. بقيت متابعة الأداء والتصنيف المالي منفصلة. أُصلحت Z6-07 في a98b53b9 بإزالة المسافات المكررة من فاصل حقل فترة الورشة. اختُبر الرفض والقبول على الاستضافة. لا يشمل ذلك لمس جهاز فعلي.

ظهرت Z6-08 في تصدير التدفقات العربي. اختلف عنوان مبلغ التشخيص عن مبلغ الحركة فنتج عمودان. صُحح عنوان المصدر في a92c5f57 واختُبرت البيانات الأساسية ثم ضُبط [تخصيص الديمو](DATA_CORRECTION_REGISTER.md#z6-label). عاد التصدير العربي إلى سبعة أعمدة مثل الإنجليزية. لا يزال تعميم تحديث الكتالوج على أي بيئة أخرى قرار إصدار مستقل. راجع [دليل النشر](evidence/Z6-20261221-06/README.md).

### متابعة PF09 بعد نشر المرحلة السادسة

ثبت توقف انتظار ظهور القائمة بعد 155 ثانية في محاولة من ثلاث بعد انتهاء حمل الاختبارات. لا تتوفر حالة HTTP لهذه المحاولة. نجحت الإعادة وأثبتت [قياسات المتصفح](evidence/Z6-20261221-06/README.md) تفاوت الصلاحيات وتزامن عدد كبير من طلبات JavaScript البطيئة. يلزم فصل زمن انتظار الشبكة عن زمن استجابة الخادم وتحديد التبعيات المطلوبة قبل ظهور القائمة. لم تُرفع مهلة التطبيق ولم تُخفَ أخطاء الدخول.

<a id="z65-startup"></a>
## Z65 · أداء الإطار المحمي

| الرمز | الحالة | الدليل والإجراء |
| --- | --- | --- |
| Z65-01 | أُصلح وأعيد فحصه على الديمو | أزال f08ea401 التسجيل المبكر للخدمات غير اللازمة والمكوّن من الإطار. أثبت [توقيت الملفات](evidence/Z65-20261221-01/scripts.csv) تراجع عدد الطلبات وبقاء فرق كبير في الوقت قبل الإرسال عند إعادة استخدام الصفحة القديمة. |
| Z65-02 | متابعة مفتوحة | تباين زمن الصلاحيات حتى 24.393 ثانية قبل النشر. [انتظار القائمة 155 ثانية](evidence/Z6-20261221-06/startup.json) بلا حالة شبكة موثقة. لا يُنسب إلى 503. عند التكرار يلزم ربط وقت المتصفح مع وقت الاستضافة وقياس طلب الصلاحيات والتهيئة في المحاولة نفسها، مع حجب بيانات الجلسة. |
| Z65-03 | متابعة حجم البداية | الحزمة الأولية ما زالت 5.01 ميجابايت قبل ضغط النقل. لا يشمل إصلاح الإطار تغيير القواميس أو تقليص حزمة الدخول. افحص توافق اللغة المحفوظة والوضع غير المتصل قبل أي فصل للقواميس. |

<a id="zr-01"></a>
## عيب ZR-01 · ضياع فلاتر المعدات عند التحويل

أعادت روابط Equipment العنوان الصحيح دون حالة قائمة Fleet. صُححت وجهات القائمة والإنشاء والتفاصيل والعرض والتعديل مع حصر معاملات القائمة. نجحت الإعادة محليًا بالعربية والإنجليزية على المقاسين مع فحص الإلغاء والتجاهل. [الدليل](PHASE_R_REDIRECTS.md). أُغلق العيب تقنيًا بعد [إعادة الاختبار على الديمو](PHASE_R_REDIRECTS.md#hosted).

## متابعة القبول الشامل في 21 ديسمبر

- الملاحظة ZR-02 مفتوحة. ظهر 502 غير محدد الطلب ثم 503 في تهيئة الخدمات الثلاث عند إعادة الفحص. [نجحت الإعادة دون اعتراض الطلبات](PHASE_R_REDIRECTS.md#hosted). يلزم أثر زمني من الاستضافة قبل استنتاج السبب.
- الملاحظة ZG-01 مفتوحة لملكية البيانات. [ثلاث علاقات](evidence/ZG-20261221-01/shared-dependencies.csv) من جدولين مستبعدين من الاختيار المباشر إلى أصول مرشحة تتطلب قرار ملكية وفحص أثر المفاتيح الخارجية قبل أي اعتماد للمسح. لم يُنفّذ مسح ولا يثبت الفحص تسربًا بين الشركات.
