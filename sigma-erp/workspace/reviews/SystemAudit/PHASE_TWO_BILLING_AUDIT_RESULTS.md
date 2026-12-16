# Phase two · Billing, collections and purchasing

| Field | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Latest cycle | [Z2-20261216-02](#cycle-02) · 16 December 2026 · Codex |
| Decision | Open. [Phase one](PHASE_ONE_FINANCE_REVIEW_AR.md) remains open separately for independent review. |

[Scope](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves) · [Attempts](QA_EXECUTION_TRACKER.md#wave-two-01) · [Findings](DEFECT_REGISTER.md#wave-two-01) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

## First cycle · Z2-20261216-01

Six backend failures and two reproducible Angular failures need investigation. Five more Angular specifications could not compile. The 25 billing comparisons below matched their expected values. No complete business journey or root has been accepted.

| Run | Reproducible selection | Observed result |
| --- | --- | --- |
| B01 | [Backend cases](evidence/Z2-20261216-01/backend.csv) marked billing | 252 of 258 passed in 25 classes. Six failed. No skips. |
| B02 | Same build, three MonthCloseAdministratorTests methods or variants beginning Accrual_check_ | 3 of 3 passed. An interior gap blocked closing. Adjacent and overlapping coverage met this check. |
| B03 | All 65 [Angular files](evidence/Z2-20261216-01/angular.csv) | Build failed before execution. [38 diagnostics](evidence/Z2-20261216-01/compile.csv) in five purchase specifications. |
| B04 | Same selection minus only those five files | 196 of 198 passed. Two failed in the embedded purchase order. |
| B05 | Same embedded order specification alone | 11 of 13 passed. Both failures recurred in the opposite order. These repeat B04. |
| B06 | [Expected and observed values](evidence/Z2-20261216-01/billing.csv) from the rental and lease services | 18 comparisons repeated with seven additional checks. 25 distinct matches. No durable writes. |

### Baseline and reproduction

- Documentation base 67148a5. Backend 0db84342 on Test. Angular f9703157 on master. No application edits, reset, migration, deployment, third-party delivery or hosted access. Separate local EF InMemory and SQLite fixtures were discarded after the checks. The SQL Server translation test generated query text only. No SQL Server result or performance acceptance follows from it.
- Run dotnet test on tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj with --no-restore -m:1 /p:UseSharedCompilation=false and a FullyQualifiedName filter joining the B01 class names in the CSV with OR. Prefix each with SiGma.BranchAccess.Tests. and end in a dot. The build succeeded with 44 warnings, including CS0114 on BillService.UpdateCoreAsync. The original 26 file stems included MonthCloseAccrualCoverageTests, a partial class file. B02 selected the actual class and method prefix with --no-build. The two TRX files contain 261 distinct names.
- For each Angular selection use a temporary tsconfig extending tsconfig.spec.json, including src/**/*.d.ts and exactly the selected spec paths. Run ng test --watch=false --browsers=ChromeHeadless with one --include per path and the temporary --ts-config. Windows, Chrome Headless 159. No live browser journey, device, visual, export or lint acceptance. Temporary selection files removed.
- Local SHA-256 prefixes for B01 through B06 in order are 210575DF9810, 4DD78D59D305, 22852EEF98F0, 8F3F7432E226, E990C10F20B5 and 4420F20C40C9. Commit only the normalized evidence.

<a id="cases"></a>
## Scenario reconciliation

The [customer billing policy](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md), [rental handoff](../RENTAL_INVOICE_CURRENT_STATE.md), [purchase handoff](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) and [decision register](BUSINESS_RULES_DECISION_REGISTER.md) set the expected behavior. The scenario links identify the corresponding X records. Each row has partial evidence only.

| Case | Observed in this cycle | Still needed |
| --- | --- | --- |
| [T01](END_TO_END_TEST_SCENARIOS.md#t01) | With invoice date 20 Dec 2026, terms of zero and 15 days produced 20 Dec and 4 Jan 2027. The first constructed invoice kept 20 Dec after the policy changed. | Reload a posted document after a change and reconcile its statement. |
| [T02](END_TO_END_TEST_SCENARIOS.md#t02) | Exposure 100 gave no warning at 100, a warning at 99 and no warning at zero. Changing the limit after preview returned 409 in GenerateAsync and left zero invoices and journals. | Change posted exposure alone, test competing writers and verify the warning on screen. |
| [T03](END_TO_END_TEST_SCENARIOS.md#t03) | Exempt and zero-rated snapshots kept distinct classifications at zero tax. Empty TRN fell back to company VAT. A supplied TRN took priority. B01 also exercised separate driver drafts. | Prove both payer classifications and reconciliation on one posted document set, including tax output. |
| [T04](END_TO_END_TEST_SCENARIOS.md#t04) | Lease-specific calendar months covered 10 Jan to 10 Mar 2028 in three adjacent periods. On 29 Feb, post showed one due and advance showed two. Removing both overrides gave two date-to-date periods. B01 rejected duplicate or stale lease generation. | Change the rule after a consumed February period and reconcile stored quantities and totals. |
| [T05](END_TO_END_TEST_SCENARIOS.md#t05) | The partner currency lookup and eight miscellaneous invoice scope checks passed. MiscellaneousInvoiceService.cs lines 78–81 and 152–162 check base currency on create and currency changes on edit. Rental generation selects the base at lines 360–366. | Execute the missing, base and foreign preference create/edit matrix and prove rejection leaves no journal. |
| [T06](END_TO_END_TEST_SCENARIOS.md#t06) | With customer discount 10% and gross 100, stored discounts 10 and 7 produced 90 and 93. RentalAgreementService.cs lines 2662–2674 read the default only when enabled and the discount is zero. | Exercise initial contract creation, manual override and reapproval. The calculation started with a saved discount. |
| [T07](END_TO_END_TEST_SCENARIOS.md#t07) | Three stored events of 20 produced 23, 22 and 23 after changing current surcharge values. Including rent 100 gave 168 and four items. Duplicate selection failed. | Prove duplicate reference at registration, driver billing, reversal and reissue. Resolve [B-06](DEFECT_REGISTER.md#wave-two-01) before signing off void behavior. |
| [T08](END_TO_END_TEST_SCENARIOS.md#t08) | Opt-out and opt-in, including an invalid-domain test recipient, reached the invoice snapshot. QueueAsync checks the generation transaction and existing invoice key. | Exercise the outbox, duplicate commit and failed transport using a fake delivery service. No mail was sent. |
| [T09](END_TO_END_TEST_SCENARIOS.md#t09) | Six agreements gave five groups. Only 231 and 232 shared both project and branch. A second project, another branch and two missing projects each stayed separate. Every group showed batch exposure 600. | Repeat with a branch-limited actor and reconcile generated documents. |
| [T10](END_TO_END_TEST_SCENARIOS.md#t10) | ClubInvoicingCharges reached both snapshots without changing the 100 total. RentalInvoiceGenerationService.cs lines 229–230 compare group policies. | Exercise conflicting inputs. Printed grouping awaits [D03](BUSINESS_RULES_DECISION_REGISTER.md#d03). |
| [T17](END_TO_END_TEST_SCENARIOS.md#t17) | TaxAdvanceServiceTests passed all 13 variants including refusal to post an unpaid advance and draft reservation handling. | Reconcile the exact 40 + 60 collection, allocation of 70, rejection of 31, reversal and receipt origin. |
| [T21](END_TO_END_TEST_SCENARIOS.md#t21) | B01 passed two reservation checks, five purchase approval checks and supplier allocation context. The hidden branch consumed capacity without becoming visible. B03–B05 and supplier receipt setup prevent acceptance. | Trace request, order, partial GRN, bill, return, stock, cost, tax, payable, payment and retry in one fixture. [R06](REGRESSION_TEST_MATRIX.md#r06) remains partial. |
| [T38](END_TO_END_TEST_SCENARIOS.md#t38) | Five of the 13 advance checks above replayed a pre-seeded allocation with matching, changed, voided or retargeted data. | Interrupt after commit and compare a retry with a second valid reference of identical amount. Reconcile bridge and remaining credit. |

### Repeating B06

Use the isolated RentalSettlementPhasesTests fixture, its accounting rows and source and generation services. The actor has access across the test tenant. Use a two-decimal AED base, one company on MergeByProject, one selected daily rent of 100 per agreement, 19–20 December 2026, post billing and no previous journals. Use agreements 230 and 235 without projects, 231 and 232 for project 71, 233 for project 72, all in branch 10. Use 234 for project 71 in branch 20.

1. Read 230 through RentalInvoiceSourceService.ReadAsync. Pass its agreement, recipient flag and period to PreviewAsync in CustomerRule mode. Inspect the invoice returned by the internal BuildInvoice mapper without persisting it. Vary the policy as in T01–T03 and reuse the original fingerprint after lowering the limit. Check the database counts after rejection.
2. Preview all six. Then set the stored discount on 230 to each T06 value. Seed immutable fine, Salik and Darb events for 235 with fixed 3, percentage 10 and fixed 3. Use their recorded IDs for T07. Vary separate versus club-with-rental, independently of the print flag.
3. In LeaseInvoiceGenerationTests change fixture 102 to the leap-year interval above. Set billing row 12 to general DateToDate and Post. Override with CalendarMonth and each timing, then clear both overrides. Compare ReadAsync boundaries as half-open intervals. The CSV uses MMdd endpoints in 2028.

## Limits and next checks

The [32 roots](SYSTEM_SCREEN_REVIEW_TRACKER.md) remain open. This cycle covers selected document, settings, approval and report operations. It does not cover all routes, modes, role changes, keyboard behavior, RTL, layouts, cache invalidation, translation, print, history, accessibility, performance or release readiness. No new Speed or Odoo equivalence review was performed. [X11](CROSS_SCREEN_IMPACT_REGISTER.md#x11) remains a rental dependency with [D04](BUSINESS_RULES_DECISION_REGISTER.md#d04) pending. The [data ownership gate](DATA_RESET_COVERAGE.md#dr-gate) remains open for live stores. No K variant, approval row or regression pack inherits a pass from these runs.

Original follow-up, addressed in [cycle 02](#cycle-02). Reproduce the report projection on a disposable relational fixture first. Then align purchase test inputs to the current decimal contract, review both repeated UI failures and rerun all 65 files. Reconcile supplier payment history and the signed price fixture separately. Keep the original failed attempts for comparison.

<a id="fix-plan"></a>
## Correction scope · 16 December 2026

The owner requested correction of the phase two failures. Preserve the original attempts above. Do not change signed pricing, posting, access grants, stored documents, SQL schema or the independent finance gate.

| Concern | Rule and reference | Target |
| --- | --- | --- |
| B-01 · UI07 and BE17 | [Invoice report contract](../SALE_REPORT_BASE_ON_INVOICE_CONTRACT_FREEZE.md), BE9 and SalesReportsService.InvoiceSaleRentalLines | Check the optional agreement on a relational fixture before changing the shared report. Preserve credit minus debit, source validation and branch scope. |
| B-02, B-03 · BE8 and BE15 | RentalSettlementPhasesTests.Master_contract_enforces_the_exact_approved_line_price, Payment.RecordDecision and Master5 fixture isolation | Verify rejection without a quotation and acceptance of the approved price. Supply tenant and actor on generated approval logs in the test only. |
| B-04 · UI14 and UI19 | BillPurchaseOrderDraft and the purchase document money controls | Preserve string money values in data, form and expectations. Keep counts and identifiers numeric. |
| B-05 · UI13 and UI26 | PurchaseOrder details, sourceReadCancelled and baseEditable | End a captured session once. Assert media access both while loading and after the source is ready. Preserve independent cleanup. |
| B-06 · BE15 | [Lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) and InvoiceActionService.ReleaseRentalSourcesAsync | Verify current void and unapprove semantics against newer decisions. No financial policy change by inference. |

<a id="cycle-02"></a>
## Cycle 02 · Fixes and local retests

16 December 2026 · Z2-20261216-02 · [Run ledger](QA_EXECUTION_TRACKER.md#wave-two-02) · [Retest decisions](DEFECT_REGISTER.md#wave-two-02)

The six original .NET failures passed on retest. All 65 Angular specifications compiled and ran together. The [application file manifest](evidence/Z2-20261216-02/files.csv) identifies the local edits and base revisions. The documentation PR contains evidence only. No deployment, hosted database, schema migration or live posting was involved.

| Finding | Change and observation |
| --- | --- |
| B-01 | The report compared an optional projection to null. EF tried to materialize a missing agreement. The same three failures occurred on SQLite once the fixture honored the configured Boolean defaults. The query now checks the nullable agreement key and reads optional scalar fields. A standalone credit of 20 and a linked debit of 5 give −15 revenue. The independent row has blank agreement fields. The linked row keeps the agreement, status, vehicle and type on both providers. Missing original currency evidence is refused. |
| B-02 | A master without a quotation is rejected. With an approved quotation, line 72 supplies 3900 even when the request supplies 4200. The test verifies the stored line, price and availability for invoicing. Pricing rules were preserved. |
| B-03 | The generated supplier approval log now receives the payment subscription and creator in the test fixture. Both receipt types reach the reader and return the remaining 60 on 100 after allocating 40. |
| B-04 | Updated five purchase specs for exact decimal text, preview responses, branch, actor and currency context. Numeric input tests separate local draft setup from cold lookup tests. The HTTP test controller answers settings and currency reads. Both enabled and disabled paths, exact amounts, numeric quantities, accessibility and focus remain asserted. |
| B-05 | The merged session and access streams could notify twice. The first cancellation now completes the subscription. Media grants alone do not enable attachments during loading. Both states are checked. No production permission changed. |
| B-07 · found during B-04 | Staging requests marked only the form dirty. Locking source fields recomputed that state. A capacity rejection could leave an unsaved draft without its warning. Marking selected quantities dirty preserves the edit state before save and after rejection. The selected quantity remains 10. |

### B-06 · Rental invoice lifecycle

The [row action decision](../INVOICE_ROW_ACTIONS_CONTRACT_FREEZE.md) specifies flag-only void without a reversing journal. The [earlier period guidance](../RENTAL_INVOICE_GENERATION_FINAL_RECONCILIATION.md) and [charge guidance](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md) retain consumption after void. Current code releases the source. The financial rule remains open. No runtime change was made to invoicing or posting.

| Operation on rental invoice 611 | Observed state |
| --- | --- |
| Unapprove | The journal is unposted. Charge 601 stays assigned to 611. No new candidate is returned. |
| Void | The original journal remains posted and flagged void. A second void fails. The original source row is soft-deleted. Charge 601 becomes the single available candidate. |
| Preview, generate and repeat | One replacement invoice receives the charge. Replaying the same request fails. Two source rows remain, one historical row for 611 and one live row for the replacement. |

The fixture uses EF InMemory, a test unit of work, an open test period, fixed account mappings and an authorizer limited to ManageApproval for invoice 611. No email was requested. This is sequential evidence for a supplementary charge. SQL Server locking, concurrent generators, recurring periods, traffic-fine linkage, driver invoices and post-settlement behavior require separate evidence.

### Reproduction and evidence

- B07 reproduced three nullable failures in six SQLite report checks before the query change. The initial SQLite seed had failed on Boolean defaults. B08 passed all 11 focused cases. B09 passed both rental actions after supplying the missing test request authorizer.
- B10 used the cycle 01 dotnet test command with all 25 B01 class selectors and the B02 method prefix in one filter. [Backend reconciliation](evidence/Z2-20261216-02/backend.csv) matches 261 originals and four new variants. Only the master test suffix changed from supports_Fallback to requires_approved_price. All 265 passed with zero skips. SQL Server translation was checked without executing on SQL Server.
- B11 initially stopped at a missing preview snapshot and suggested discount. The next run disconnected after 27 of 47 checks. Subsequent focused runs had 9, 8, 8 and 2 failures as setup and draft retention were corrected. The final six-file run passed 47/47. B12 used the cycle 01 ng test command with all 65 files and passed 232/232. The 47 are included in 232. The [Angular manifest](evidence/Z2-20261216-02/angular.csv) records membership and file hashes. Karma produced aggregate results and reactive-form disabled-attribute warnings. Node reported a deprecation warning.
- B13 ran node node_modules/eslint/bin/eslint.js with all eight changed TypeScript paths. Zero diagnostics. The ng build --configuration development --source-map=false --output-path command succeeded with a temporary output directory.
- B14 extended the B09 test after B10. Both action variants passed with actual replacement generation in the void variant. A final dotnet test used the B10 flags and the RentalSettlementPhasesTests method prefixes Rental_charge_is_released and Wave1_rental_invoice_preview_credit_exposure. All three passed. These repeats are excluded from the total. Recompiling the test project produced existing analyzer warnings.
- Local SHA-256 prefixes for B07–B12 are D63048BB89CF, 2594610236D5, 26A46A5CF8E3, 13C8F681DB4A, C9CE587505CD and 06BC9F48B152. B13 build is 33B3652D1AEB. B14 results are 93BF7BD7B775 and 9E51E77CFD38. Raw logs stay outside version control.

Phase two remains open. The 25 prior service comparisons were not rerun or added to these totals. D03, operational roles, device checks, historical records and live-store ownership remain separate gates. [Phase one](PHASE_ONE_FINANCE_REVIEW_AR.md) still awaits independent financial review.
