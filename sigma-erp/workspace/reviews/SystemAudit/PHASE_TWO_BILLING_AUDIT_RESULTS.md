# Phase two · Billing, collections and purchasing

| Field | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Latest cycle | [Z2-20261216-08](#cycle-08) · 16 December 2026 · Codex |
| Decision | Local run recorded separately. [External acceptance](PHASE_TWO_EXTERNAL_REVIEW_AR.md) remains open. D03 confirmed. [Phase one](PHASE_ONE_FINANCE_REVIEW_AR.md) remains open separately for independent review. |

[Scope](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves) · [Attempts](QA_EXECUTION_TRACKER.md#wave-two-08) · [Findings](DEFECT_REGISTER.md#wave-two-08) · [Data corrections](DATA_CORRECTION_REGISTER.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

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
| [T07](END_TO_END_TEST_SCENARIOS.md#t07) | Three stored events of 20 produced 23, 22 and 23 after changing current surcharge values. Including rent 100 gave 168 and four items. Duplicate selection failed. | Prove duplicate reference at registration, driver billing, reversal and reissue. See [B-06](DEFECT_REGISTER.md#wave-two-03) for the later decision. |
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

The [row action decision](../INVOICE_ROW_ACTIONS_CONTRACT_FREEZE.md) specifies flag-only void without a reversing journal. The [earlier period guidance](../RENTAL_INVOICE_GENERATION_FINAL_RECONCILIATION.md) and [charge guidance](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md) retain consumption after void. Current code releases the source. The rule was open at this point and was confirmed in [cycle 03](#cycle-03). No runtime change was made to invoicing or posting.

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


<a id="cycle-03"></a>
## Cycle 03 · Rebilling decision and remaining cases

16 December 2026 · Z2-20261216-03 · The owner confirmed B-06. When an eligible rental invoice is voided, release its periods and supplementary charges for a single live replacement. Preserve the original invoice, flagged journal and historical rows. Unapproval alone retains the reservation. Existing allocation, settlement and period gates remain in force. This decision applies to rental invoices only.

| Concern | Owning rule and reference | Verification target |
| --- | --- | --- |
| Source release and accounting | BE15, InvoiceActionService.ReleaseRentalSourcesAsync, RentalSettlementPhasesTests | History, periods, event identity, one replacement, replay and independent outstanding items |
| Billing policy and lease coverage | BE8, BE15, RentalInvoiceGenerationService.BuildPreviewAsync and LeaseInvoiceSourceService.ReadAsync | Saved terms, exposure, branch boundaries, charges, consumed coverage and totals |
| Email and amounts | BE5, BE15, RentalInvoiceEmailService, TaxAdvanceService and MiscellaneousInvoiceService | Disposable fixtures, no real recipient, single claim, rejected operations without new financial effects |
| Purchasing and guidance | BE8, Master5 and the invoice guide for /Invoice/rental/create | Trace current reservations, check changed source and keep both guide languages consistent |

Only isolated EF fixtures are allowed for these runs. No change to financial policy outside the confirmed decision, no external sending and no hosted writes.

### What changed

[Run history](QA_EXECUTION_TRACKER.md#wave-two-03) · [Findings](DEFECT_REGISTER.md#wave-two-03) · [First observations](#cases) · [Prior fixes](#cycle-02)

The combined regression passed 93/93 backend checks with no skips in 4 min 14 s. This includes 19 new variants with the Billing_ prefix. The selected Angular checks passed 20/20. These are local test counts across 13 partial scenarios. No screen has been accepted.

**B-06** is resolved for rental billing. The earlier wording is superseded in the [customer policy](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md), [generation contract](../RENTAL_INVOICE_GENERATION_API_CONTRACT_FREEZE.md), [current state](../RENTAL_INVOICE_CURRENT_STATE.md) and [historical reconciliation](../RENTAL_INVOICE_GENERATION_FINAL_RECONCILIATION.md). The English and Arabic invoice guide now describes the same behavior. Generation, posting and void code were unchanged.

**B-08** was reproduced through both bill allocation services. After a user loaded 42, a pending counter-payable debit note reserved 30. Both saves still accepted 42. The payment and debit note workflows already recognized that reservation. BillService.Allocation and BillService.SupplierDebitAllocation now use the same pending-note query as BillPayableCapacityReader. The chooser and the save inside the current transaction both subtract the pending amount. Existing treatment of posted payments, source journal history, account, branch and currency remains in place. Each affected load adds a single pending-note query for the eligible target IDs. No per-bill query loop, index or migration was added. Target-store latency has not been measured. The bill register continues to show posted due. The bilingual bill guide explains why a smaller amount can be available for allocation.

### Observed outcomes

| Case | Isolated test and result | Limit |
| --- | --- | --- |
| T01 · B-06 | Generated a 100 period from 19 to 20 December. After setting the original journal to approved and posted, changed terms to 15 days, voided and generated once more. Original due 20 December 2026, replacement due 4 January 2027. Replay failed. Two headers and two journals remained, including the posted voided original, with one historical and one live item. | Posted state supplied in setup. Customer statement and simultaneous generation still need operational checks. |
| T02 | At exposure 100 and limit 100 there was no warning. A newly seeded balanced journal raised exposure to 120 without a settings edit. Generation with the old preview returned 409. Only the seeded journal remained. Refresh showed the warning. | Sequential stale preview. |
| T03, T07 | Registered Fine, Salik and Darb for both recipients. Six whitespace-padded duplicate references returned 409. Each payer had 23 + 22 + 23. Customer rent 100 brought the exempt draft to 168. Driver draft was zero-rated at 68. Distinct tax IDs and six event links matched. The charge void versus unapprove cases were also selected again. | Drafts only. Posted tax output, external traffic fine linkage and post-settlement restrictions require further evidence. |
| T04 | Seeded the previously calculated 1 February to 1 March 2028 lease item. After removing the lease override and changing the common rule, only 10 January to 1 February and 1 to 10 March remained. Combined amount stayed 2400 with the same tax. | Source reader with a saved consumed period. |
| T05 | Missing and AED preferences allowed base-currency miscellaneous creation. A switch to a USD customer kept the original customer and journal. USD creation failed with no document or journal. Rental generation retained the base currency in all three variants. | No foreign posting or conversion. |
| T06 | New daily agreements at 100 saved discount 10 when no manual discount was supplied and retained 7 when entered. | Initial save only. Reapproval and invoice output remain separate. |
| T08 | SQLite rollback left no queue row. Repeated queueing in one transaction and after commit retained one row and the initial recipient. Delivery inside the transaction was refused. Simulated acceptance, ambiguous response and preflight failure persisted Sent, Uncertain and Failed with 1, 1 and 0 attempts. Replaying attempted deliveries did not call the transport again. | Fake transport only. No external recipient or SMTP connection. |
| T09 | A branch 10 user could not generate a stale batch containing branch 20. Five visible agreements produced four invoices totalling 500. Only 231 and 232 merged. Replaying generated IDs and amounts on SQLite returned both lines. Moving one line to branch 20 in setup hid the entire group. | Separate generation and SQL read fixtures. |
| T10 | Conflicting print flags injected at the source boundary returned RentalInvoiceGroupIncompatible before any invoice or journal. | [D03](BUSINESS_RULES_DECISION_REGISTER.md#d03) is open for printed grouping. |
| T17, T38 | Standalone funding of 40 blocked allocation. A further 60 made the advance eligible. A separate receipt-origin variant used one linked receipt of 100. Each allocation of 70 produced balanced bridge totals of 70, tax debit 3.33 and 30 remaining. Reload and replay by the same request ID kept 30. A further 31 failed. Cancellation was refused until enabled, restored 100 and kept the bridge voided on replay. A new request ID for 70 left 30. | Seeded posted documents and funding links. Discarded the response and cleared tracking to simulate retry. No network interruption or durability claim. |
| T21 | See the reconciliation below. | [R06](REGRESSION_TEST_MATRIX.md#r06) remains partial. |

### T21 · Procurement and settlement

1. Seeded approved request and order for ten, receipt for six and a posted bill for four at 10 plus 2 input tax. Receipt availability fell from six to two for invoicing. The return picker distinguished two unbilled and four billed units.
2. Saved a physical return of three. A duplicate reservation returned 409. Stock remained six until approval and fell to three once. The credit for those three could be created only once. Approval left stock at three and posted supplier debit 31.50, inventory credit 30 and tax credit 1.50.
3. The [goods return contract](../PURCHASE_RETURN_GOODS_CONTRACT_FREEZE.md) requires explicit matching. After credit approval the bill still showed 42, with 31.50 available as a separate debit source. Applying it once left 10.50. The posted supplier payment supplied by the fixture then allocated 10.50. Repeating the match and payment failed. No payment capacity or eligible target remained. One link matched the payment line.
4. In two independent B-08 variants a pending reservation on a bill of 42 restricted the available amount to 12. The old request returned 409 and created no link. Applying 12 succeeded. Another 0.01 was refused. Marking the note void in setup released 30. Applying that brought actual links to 42. This did not exercise the debit note void command.

The test uses service calls for goods return, credit, approval, bill matching and payment allocation. Upstream documents, payment posting and opening ledger lines are fixtures. The branch stock reader checks quantity. The amount checks reconcile the posted bill and credit, without claiming independent inventory costing, a paid-before-return scenario or a complete operator journey.

### Reproduction and boundaries

- [Application manifest](evidence/Z2-20261216-03/files.csv) identifies the ten application files changed or extended in this cycle by local byte hash and base commit. Prior cycle changes are still present. Only documentation and sanitized evidence belong to the documentation PR.
- Use the cycle 01 dotnet test command with the full classes in the [result list](evidence/Z2-20261216-03/backend.csv), except RentalSettlementPhasesTests limited to Billing_ and Rental_charge_is_released, and RentalWave2AuditTests limited to Billing_. Join the fully qualified prefixes with OR. The focused rebuild recorded 44 warnings including the existing BillService.UpdateCoreAsync warning. No edits to the schema or live data.
- The first compile needed test imports. In two attempts the InMemory provider could not run the keyless ownership UNION for T09. Read generated keys and totals separately and exercise the mapped read on relational SQLite. No production query or permission change was needed. The procurement test initially assumed automatic credit matching. After adding explicit matching, the test needed the actual BillService dependency at payment allocation. Both setup issues were resolved before reproducing B-08.
- Angular used the same temporary selection procedure as cycle 01 with [five specs](evidence/Z2-20261216-03/angular.csv) and one build worker. Chrome Headless 159 reported 20 successes, with a Node deprecation warning. ESLint on invoice-guide.ts and bills-topic.ts and ng build --configuration development --source-map=false to a temporary directory passed. This covers compilation and selected components. No device or visual acceptance.
- All fixtures use disposable EF InMemory or SQLite. No SQL Server writes, hosted tests, email delivery, migration or deployment. The first and second cycles are separate baselines. No repeated attempt is added to this run.

Phase two remains open for D03, operator and device checks, concurrency on the target provider, historical data, costing and final output reconciliation. [Independent financial review of phase one](PHASE_ONE_FINANCE_REVIEW_AR.md) remains open.


<a id="cycle-04"></a>
## Cycle 04 · Local runtime, concurrency and print

16 December 2026 · Z2-20261216-04 · The owner requested browser, concurrency and printing checks plus fixes. Keep the [rental decision](#cycle-03) and [phase one review](PHASE_ONE_FINANCE_REVIEW_AR.md) unchanged. No deployment.

| Concern | Rule and reference | Verification |
| --- | --- | --- |
| Detail and loan schedule | BE7, BE15, BillService.LoadSavedInstallmentsAsync, BillProfiler | Keep the authorized bill as owner. Filter the optional plan and effective rows without changing the response contract. Check relational translation and runtime reads. |
| Lookups and routes | UI26, BE8, purchaseRequestAccess and AssetTypeService | Match the editor and action dependencies to the actual resource. Keep server authorization in place. |
| Concurrent saves | BE15, BillPayableCapacityReader and AllocateBillCoreAsync | Two scoped users on a separate LocalDB copy. Compare status, allocation links and totals. |
| Viewports and print | UI1, UI13, UI20, ReportPrintSession | Inspect routes, action reachability, paper and restoration in both directions. Preserve existing print grouping pending D03. |

**Viewport contract before edits.** Use the short-screen option of the existing FilterPanel as in Receipt for the affected registers and candidate readers. Keep the Bill editor tabs, totals, footer, validation, access and one parent form. Place type selection in the scrollable Basic pane and keep the saved type visible in read mode. UI21 assigns print visibility to styles.scss under ReportPrintService. Existing no-print markers must suppress controls on paper. No change to fields, tax, document ordering or D03.

### Runtime scope and repeatability

Codex · 16 December 2026 · [Run ledger](QA_EXECUTION_TRACKER.md#wave-two-04) · [Defects](DEFECT_REGISTER.md#wave-two-04) · [Application files](evidence/Z2-20261216-04/files.csv).

- Restored separate checksum / COPY_ONLY LocalDB copies for ERP, identity and subscriptions. Checked all six physical files and guarded setup against the wrong instance, database, tenant or branch. No writes to the source databases or hosting. No deployment, migration or outbound mail.
- Used two test identities without tenant administration in branch 1 of tenant 47001. The editor had AssetType.Lookup. The other account had Asset.Lookup without AssetType.Lookup. These are synthetic permission profiles. Actual operator grants still need review. Angular development output used local port 4288 with only the service port mappings changed in memory. Server, identity and subscription endpoints used local HTTPS on 7218, 7220 and 7242. Browser requests outside that set were blocked. API scripts used the system certificate store after the first certificate error. No certificate validation bypass or production settings change.
- [Eight focused backend tests](evidence/Z2-20261216-04/backend.csv) passed. The initial relational fixture passed 7/8. SQLite cannot execute the separate lifecycle APPLY query. The final SQLite test executes both real projections, including missing plan, deleted, superseded and foreign rows. The full detail endpoint ran against SQL Server LocalDB. The earlier cycle counts overlap this selection.
- Chrome Headless 159 ran [12 selected spec files](evidence/Z2-20261216-04/angular.csv), 47/47 passed. Used the temporary tsconfig procedure from cycle 01. ESLint passed on the changed voucher templates, bill access and guide. Development build passed with source maps off and one worker. Node reported util._extend deprecation and Angular warned about disabled binding on a reactive form. No failing assertion. The manifest records local file bytes on top of earlier uncommitted work.

### B22–B25 · Reads and simultaneous writes

| Check | Observed on the isolated runtime | Reconciliation |
| --- | --- | --- |
| B22 · bill detail and create | Before correction GetById/102 returned 500. Isolating query translation located the nested installment projection under the conditional plan. Separate scoped projection restored 200 for 102, 103, 105 and 106. Bill 105 returned only two current installments of 21 in January then February 2027 despite reversed input and a deleted row. | Editor loaded AssetType/GetSelect with 200 after the lookup correction. The other identity reached /access on direct create. The initial request-list denial was a singular permission name in setup. With PurchaseRequests.View the list loaded. |
| B23 · same target, two paths | Bills 103 and 104 each carried a posted 42 and pending debit note 30. Both stale attempts for 42 returned 409. With 12 available, the general bill source won for 103 and the direct attempt returned 409. Two direct attempts on 104 yielded one 200 and one 409. | SQL showed one link for 12 on each target. Posted due 30 and reserved 30, so available zero. Both detail responses returned CanAllocate false. Bill 105 retained the action. Pending amounts did not close the bills. |
| B24 · last source balance | The same debit source on bill 106 had 18 left. Bill 102 had 40 due after an earlier 60 allocation. Competing direct and source-side posts for 18 produced 409 and 200. Retrying the source returned 409. | One new 18 link, due 22. Source 402143 distributed 12 + 12 + 18 = 42. Exhausted source disappeared. No extra journal from any matching operation. |
| B25 · same rental period | Both previews agreed on 100, zero tax, due 31 December. Simultaneous generation gave one 200 and one 409. Replay returned 409. | Exactly one period for 15–16 December on invoice 147. Fifteen days from 16 December gives 31 December. Journal 200958 remained unposted with debit and credit of 100 each. Journal count moved from 29 to 30. Zero mail rows. |

[Write timings and statuses](evidence/Z2-20261216-04/writes.csv) record four pairs dispatched in the same client millisecond from independent authenticated contexts, plus two stale submissions and four retries. A 409 is the expected conflict. Timings include local contention. This sample does not establish transaction overlap at a specific SQL statement, throughput or real network recovery. No void, approval or customer delivery was performed in this runtime cycle.

### B26–B28 · Browser and print

**B26.** [156 layout observations](evidence/Z2-20261216-04/viewports.csv) cover 13 route states in Arabic RTL and English LTR. Chrome 159 used touch emulation at 320×640, 390×844, 667×375 and 768×1024, then pointer contexts at 1024×768 and 1440×900. The light-theme run found no page overflow or visible error component. The over and v columns measure document overflow in CSS pixels. Tables may scroll internally. Hit measures a first-row action when present, not every control. Rows and totals are synthetic.

- Before correction the short-screen filters hid the first result. After collapse, [Bills](evidence/Z2-20261216-04/v9-bills-ar-667.png) and Invoices showed reachable actions. Expanding and searching by touch returned four bills and one invoice in both languages. [32 dark-theme searches](evidence/Z2-20261216-04/search.csv) returned HTTP 200 across the two registers, rental and lease candidate readers, purchase requests, orders, receipts and returns at 667×375 and 1440×900. Empty purchasing lists verify search and empty state only. No populated purchase journey was inferred. Tax advance creation showed an unconfigured deferred revenue account. No advance was submitted.
- **B27.** [Create](evidence/Z2-20261216-04/v9-create-ar-667.png) places type selection in Basic Information. At 667×375 the earlier 4–5 pixel field area gave way to a 197 pixel scrollable form. All six touch footer checks passed after scrolling. [Saved lines](evidence/Z2-20261216-04/lines9-bill-ar-667.png) now show the first row in a 123 pixel table area. All [12 line checks](evidence/Z2-20261216-04/editor.csv) reached the first cell across create, ordinary and installment bills, two languages and two sizes. Additional 667-wide checks at heights 559, 560 and 561 retained access to the footer. No editing or deletion of saved rows in this run.
- **B28.** [12 A4 outputs](evidence/Z2-20261216-04/print.csv) from the actual Print button at 390 and 1440 in both languages. The harness intercepted the native dialog, emulated print media, generated Chrome PDFs and dispatched afterprint. Each showed the expected amount with zero visible marked actions and restored the shell. All eight corresponding page pairs had identical SHA256 hashes after rendering with pdftoppm at 900 pixels. The [ordinary bill](evidence/Z2-20261216-04/p-v9-regular-ar-390-1.png) showed 42 on one page. The loan showed two installments of 21 on [page one](evidence/Z2-20261216-04/p-v9-bill-en-390-1.png) and total 42 on [page two](evidence/Z2-20261216-04/p-v9-bill-en-390-2.png). Paid is the seeded installment status. [Rental output](evidence/Z2-20261216-04/p-v9-invoice-ar-1440-1.png) showed dates, amount 100, tax zero and total 100 on one landscape page. Print grouping under D03 is unchanged. Physical printers and native mobile dialogs were not exercised.

**Localization dependency.** The older database catalog overrode the corrected Arabic source for invoice.amount and invoice.amtAndTax. Neither key had a tenant override. Exported 53,353 values with [the backend localization workflow](../BILLS_ACTIONS_CONTRACT_FREEZE.md#localization-release) and imported the verified catalog only on the isolated ERP copy. Version 352b4914cba50c8c9cfde2c58fd390d52fa67f153dd73605201e80e0877b975c. SQL and both Arabic PDF contexts returned المبلغ and المبلغ + الضريبة. Environments on the old catalog still need the matching release import. No hosted database was changed.

**Attempt history.** A suspended network interrupted an earlier dark run and setup timed out once. After recovery, simultaneous sign-ins with the same test identity produced a 409 concurrency conflict in two pairs. Staggered sign-ins succeeded. This is separate from the two-user billing races. The first light search listener shadowed its route variable. The corrected listener matched all four responses. A desktop footer probe while lookups were pending missed the button. After waiting for enabled state it passed. A follow-up assumed Basic was selected across routes and timed out twice. Explicit selection passed in Arabic on both sizes. The browser canceled some duplicate lookup requests. Replacement reads returned 200. Counts use only the completed sample per variant.

**Disposition.** Local retests passed for the listed fixes. No root accepted. Keep phase two open for operator roles, real devices and printers, populated purchasing and advance workflows, long records, historical data, costing, grouping D03 and finance reconciliation. The four temporary listeners were stopped. [Phase one](PHASE_ONE_FINANCE_REVIEW_AR.md) remains open separately.

<a id="cycle-05"></a>
## Cycle 05 · Operational procurement and prior records

16 December 2026 · Z2-20261216-05 · T21 / R06. The owner requested runtime, purchasing and historical checks, corrections and documentation. [Phase one](PHASE_ONE_FINANCE_REVIEW_AR.md) remains separate.

| Concern | Authoritative reference and shared owner | Expected comparison |
| --- | --- | --- |
| Request, order and receipt | BE14, PurchaseRequestService.PriceDetailsAsync, PurchaseOrderService and GoodsReceivedNoteService | Verify native creation and approval, blocked writes, conversion and receipt capacity. Preserve the distinct request estimate and supplier rate rules. |
| Goods return after payment | BE15, [goods contract](../PURCHASE_RETURN_GOODS_CONTRACT_FREEZE.md), BillService.AllocateAsync and PaymentService | Return reduces stock once. A separate credit debits the supplier. Only explicit matches consume the credit. |
| Credit balances | BE7/9/15, Service.GridFilterProjection, PurchaseReturnService and WhereLedgerEffective | Approved live credits use effective matches, including subsequent allocations. Keep one value for the list, both detail paths and filters before count. Preserve financial-only selections, branch scope and stored amounts. |
| History | [Partial receipt contract](../PURCHASING_PARTIAL_GRN_BILLING_DOMAIN_API_CONTRACT_FREEZE.md), ProvenBillLine and SupplierStatementCutoffTests | Missing proof must not fabricate an amount. Inspect saved history and cutoffs without rewriting old bills. |

### B29–B32 · Operational run

[Execution](QA_EXECUTION_TRACKER.md#wave-two-05) · [Findings](DEFECT_REGISTER.md#wave-two-05) · [Application file hashes](evidence/Z2-20261216-05/files.csv) · [HTTP attempts](evidence/Z2-20261216-05/http.csv)

- Restored three separate checksum-verified LocalDB copies from cycle 04. Verified the six files and isolated tenant, branch and local service settings. Used two synthetic roles, a stock item, unit and accounts in branch 1. Chrome signed in locally. The test harness submitted the business commands to the local HTTPS APIs. These were not manual form submissions. Hosted repairs are a separate operation below.
- **B29.** Requested ten at 10. Editor approval returned 403. Conversion before approval returned 409. The approver released the request. Conversion succeeded once and an excess conversion returned 400. The receipt draft became available after order approval. Two drafts for six each competed for ten. One posted, the other exceeded four remaining. The request estimated 105 with standard tax. An unregistered supplier had zero bill tax. Checked the different rate sources without changing the estimate.
- **B30.** Bill 107 reserved four at 10 from receipt 3, leaving two. Repeating returned 409. Approval posted 40 to stock against supplier. Payment 30232 posted 40 to supplier against cash and matched the whole amount. Repeating returned 409 and the settled bill no longer accepted allocations. Returning three billed units released order capacity to seven. Approving the physical return made no financial entry. Credit 2 posted supplier debit 30 and stock credit 30. Duplicate return and credit attempts returned 409.
- **B31.** Matched 12 of credit 2 to older bill 102. Bill due changed from 22 to 10. Before correction both return reads still said 0 allocated and 30 free. The 12 and 18 filters missed the credit and 30 found it. After correction both reads showed 12 and 18. The two filters found the credit and 30 did not. Allocating the last 18 to bill 108 succeeded once, left 13.49 due and removed the exhausted source. Repeating returned 409. The list and both detail routes returned 30 and 0. The credit could not be voided. The list uses one settlement batch for the page. Grid expressions evaluate before count and paging. No per-row settlement query, schema or index change. No load or plan benchmark.
- **B32.** Replacement receipt 5 posted seven. The earlier excess draft still failed. With a synthetic supplier tax registration, three units at 10 less 0.01 posted 29.99 to stock and 1.50 input tax against 31.49 payable. Returned all three and issued separate credits for one and two after removing the registration and changing the current tax link. Credits 4 and 5 preserved the original tax account, net 10 + 19.99 and tax 0.50 + 1.00. The last extra credit returned 409. Restored the tax link and verified the original supplier field. Six new journals balanced. Approved receipts 13 less physical returns 6 left 7, matching the picker split of 2 unbilled, 1 billed and 4 unbilled. Credits did not reduce quantity twice. This checks quantity and posting, not an independent valuation.

### B33 · Historical reads

| Probe | Observed |
| --- | --- |
| Five earlier and two new bills | Seven successful detail reads. The earlier set included a null type, five missing posted net snapshots and no received-line proof. The two new bills returned 40 and 31.49. |
| Supplier statement from 1 December | November invoice of 100 remained outstanding at 100 through 14 December. Payment dated 7 December had allocation date 15 December. Due fell to 40 that day and 10 on 16 December after 18 and 12. The end date controls effective matches. |
| Synthetic missing net on bill 107 | Saved bill remained readable. Only the two unbilled units were offered. Attempting a billed return returned 409. Restored 40. |
| Synthetic missing receipt-line reference on bill 107 | Billing picker omitted receipt 3, returns returned 409 and bill preview returned 400. Restored line identity 3, verified both original fields and repeated the reads. |

### B34–B36 · Checks, corrections and remaining scope

- [Backend](evidence/Z2-20261216-05/backend.csv) recorded the pre-fix failure and 38 passing retests. Includes partial and complete matching, deleted allocation, voided counterpart, payment, receipt capacity, approvals, stock and supplier cutoff. [Five additional SQLite tests](evidence/Z2-20261216-05/branches.csv) covered restricted whole-document reads, mixed effects, supported headerless journals, fallback and invoice totals. ServerAPI debug build passed with 13 warnings. Used dotnet test on the branch access project with the listed methods and classes. Counts overlap earlier cycles.
- [Ten populated list checks](evidence/Z2-20261216-05/lists.csv) used the cycle 04 client and corrected API. [Final development client](evidence/Z2-20261216-05/returns.csv) covered 12 Chrome views at 390×844, 1440×900 and 667×375. The grid showed the two credit balances. The shared allocation header displayed the stored amounts and was absent on physical return 1. A 390-wide page hid a 4-pixel collection inside an apparently fitting document. The editor now owns its size container. The table viewport measured 346, 726 and 623 pixels respectively. The wide table retains internal scrolling. No page overflow. These are emulated sizes, not native device passes.
- Angular development build, six-file ESLint and four targeted PurchaseReturn Karma cases passed. The default spec project compiled unrelated failing fixtures including BalanceSheet. A temporary config outside the workspace was not found. Extending tsconfig.spec.json with only the return specs and declarations in the workspace succeeded, then the temporary config was removed. Chrome emitted shutdown warnings after success. The combined application suite remains unverified.
- Attempt history includes a numeric discount instead of decimal text, a wrong supplier path, incorrect fixture link keys, missing statement permission on the editor role and a GET instead of POST for preview. Corrected the fixture or request and repeated. A cold local subscription check returned 503 once and succeeded on retry. The request log contains probes and expected denials, not a pass rate. An intercepted client reload lost local access and showed the access page. Serving the new build directly with a fresh sign-in passed. Navigation cancelled pending prior-route lookups. Temporary listeners stopped.
- **B36.** The owner extended scope to correct earlier trial data and authorized branch 2 for missing branches without conflicting evidence. [Hosted before and after, exclusions and recovery](DATA_CORRECTION_REGISTER.md#batch-05) cover the operations database only. No new application deployment. Historical SQL checks do not establish hosted UI behavior. [Phase zero trial](PHASE_ZERO_AUDIT_RESULTS.md) remains separate. Phase one awaits [independent approval](PHASE_ONE_FINANCE_REVIEW_AR.md). Phase two stays open for unresolved history, actual operator journeys, advance workflows, valuation, devices and printers, D03 and finance acceptance.

<a id="cycle-06"></a>
## Cycle 06 · Advance collection, posting and historical evidence

16 December 2026 · Z2-20261216-06 · T01, T17, T38 and U01. Continue the authorized trial checks. Keep phase one open. The owner permits independent journal line branches and only unambiguous demo assignments.

| Concern | Reference and owner | Expected check |
| --- | --- | --- |
| Prepared and posted amounts | [Advance refinement](../ADVANCE_TAX_INVOICE_REFINEMENT_CONTRACT_FREEZE.md), TaxAdvanceService, InvoiceApprovalPosting and Customer Statement | Prove full collection before settlement. Keep receipt reservations and effective journal totals distinct. |
| Route change and stale reads | UI13, UI22, UI26, UI28, GoodsReturnEditorComponent, InvoiceAccessScope and TaxAdvanceService.details | Changing a detail ID must discard the previous response and cancel in-flight work. Guard display and retry by route and permission. Keep create mode separate. |
| Print | UI21, ReportPrintSession and TaxAdvanceDetailsComponent | Cancel queued output and verify document identity before printing. |
| Historical evidence | [Correction record](DATA_CORRECTION_REGISTER.md#gate) and JobService.RaiseWorkshopInvoiceAsync | Check source detail, period, posting and branch without inventing a settlement or overwriting an existing branch. |

[Run index](QA_EXECUTION_TRACKER.md#wave-two-06) · [Defects](DEFECT_REGISTER.md#wave-two-06) · [Files](evidence/Z2-20261216-06/files.csv) · [HTTP sequence](evidence/Z2-20261216-06/http.csv)

### B37–B39 · Receipt, standalone and competing requests

Used the isolated SQL Server LocalDB fixture from cycle 05 with separate operations, security and subscription stores. In the synthetic tenant we added three linked liability accounts, supplied test role permissions and used distinct editor and approver sessions. Branch 1, customer 280, EGP, 16 December 2026. Use a fresh fixture for replay. The numbers below are local. They must never be used to repair hosted rows.

| Attempts | Input and required behavior | Observation |
| --- | --- | --- |
| 1–37 | Create an exempt standalone advance for 100. Retry, change amount, reserve from a posted receipt for 105, compete for the same funds and cancel. | Retry returned 148. A changed amount failed. Draft 150 reserved 100. Stale generation and attachment failed. Empty reason failed. Identical cancellation succeeded twice, changed reason failed. Availability returned to 105. Attaching to 149 twice left just one reservation and 5 free. Approval prevented cancellation. |
| 38–73 | Approve rental 147. Apply only fully collected advance 148. Try 70 twice at once against 100, then change to 69 with the same reference. Try 31 with a new reference against another target with 40 open. | Unpaid and 40 collected both failed. Posted receipts 30276 and 30277 collected 40 + 60. Concurrent replies both succeeded with just one 70 bridge, 200971. Remaining 30. Changed reference payload returned 409. Excess 31 returned 400. Cancellation failed with the setting off, then released both sides with it on. Replaying the voided request did not reapply it. |
| 74–103 | Use standard tax on the local customer, reject a date before the receipt and compete to generate from receipt 30278. Submit two sources for 70 each against rental 147. Split the remaining application across two invoices. | One new invoice 152 for 100 + 5. One stale rejection. Only 149 won the target race with bridge 200975. The second request failed for insufficient target balance. A fresh split from 152 used 40 for 146 and 30 for 147. Bridge 200976 debited 66.67 deferred revenue and 3.33 tax, credited 40 and 30. Source retained 35. Draft 151 was voided. |
| 104–117 | Restore exempt customer setting and read saved values. Cancel a multi-target bridge twice, then the competing bridge. | Saved tax remained 5. The setting disabled cancellation until re-enabled. Two cancellations of 200976 released 40 and 30 once. Cancelling 200975 restored 147 to 100. The statement showed 40 due on 146 at the prior cutoff. At full application only the unmatched receipt credit of 5 remained among these journals. |
| 118–134 | Discard the first result, replay 50 with the same request ID and issue 50 with a second ID for the same target. Cancel each. | After replay, 50 remained. The distinct request consumed it. Exactly two 50 bridges, 200977 and 200978. Cancelling one released 50, cancelling both restored 100. Replaying the cancelled reference left 100. This exercised application retry after success, without disconnecting the transport. |

Final SQL read found all five test bridges balanced and voided, with 2, 2, 4, 2 and 2 links preserved across both directions. DeleteAtiReversal restored to 0 and customer tax rule restored to 2. Synthetic fixtures retained only in the isolated store.

### B40 · Posted tax output

For 16 December the four SalesReports endpoints for TaxReturn, print, export and detailed export returned identical entities. Three exempt bases of 100 plus one taxable base of 100, less 70 and 66.67, gave box 8 of 263.33. Tax was 5 less 3.33, or 1.67. Box 9 was zero. Box 14 was 1.67. Voided 150 and 151 were absent. Cancelling both active bridges restored 400 and 5. Branch state is null in this fixture, so the taxable amount remained unassigned and counted once. This does not approve geographical mapping or downloaded tax files. The paired customer and driver case in T03 remains open.

### B41–B43 · Display, print and regression

- [Browser observations](evidence/Z2-20261216-06/views.csv) cover Chrome at 390×844, 1440×900 and 667×375. UI6 loaded 152 then changed the ID to 150 and 148 without loading either. Status 0 means no matching response in 5.5 seconds. The screen kept 105 gross, 70 applied and 35 available, hiding cancellation. The new route test failed before the fix with object 41 still present. The view now clears stale details and the active tab, cancels pending reads and print preparation and checks returned identity. FIX6 loaded the correct amounts and cancellation reason at all three sizes. RETRY6 verified clearing on a failed lookup. FINAL6 repeated this after the service message fix. DONE6 repeated all 12 views after reversing the applications and rebuilding the print styling. No outer page overflow. ID 0 denotes create mode.
- Reading an absent advance originally showed a journal-matching instruction. It now returns the existing localized invoice lookup error. An accessible advance with a missing journal reference has a separate reconciliation error. The HTTP status remains 400. The synthetic missing ID cleared the figures and the following valid read succeeded. No new posting or change to branch permissions.
- Auto-print preparation invoked a test print callback once for each of 150 and 152 from each of two widths. Rapid navigation from 148 to 150 cancelled a queued print. [PDF checks](evidence/Z2-20261216-06/print.csv) used Chrome A4 with the content-only class in a separate run. The original single-line field clipped the 51-character description in print. The component now wraps saved text in print media. After rebuilding, all four pages had zero measured overflow on read fields. One page per file. Rendered PNG hashes at 73 dpi matched across widths for each invoice. Inspected the cancellation banner, complete receipt number, amounts and remaining balance. No physical printer or native phone test.
- [Backend selections](evidence/Z2-20261216-06/backend.csv) used dotnet test on the branch access project before the service message change, 97/97. A build using an alternate output and no dependencies omitted SiGma.Business. All 23 attempts failed to load the fixture. The regular project output with updated dependencies passed 23/23 on rerun, including 7 tax return cases and the new two-error check. The selections overlap by 15. ServerAPI build succeeded with one BillService member-hiding warning. The test build had analyzer warnings.
- [Angular selection](evidence/Z2-20261216-06/angular.csv) used the cycle 01 temporary config and Chrome Headless. The targeted run went from 3 passed and 1 failed to 4 passed. All 234 passed across 65 selected specifications including the targeted group. ESLint passed on the three TypeScript files. The final print-only change was verified by the second development build, screen and PDF reruns. No full repository suite claimed.
- The HTTP file counts 134 explicit harness calls, including probes and expected denials, excluding background browser activity. The editor could not manage workspace settings. An initial receivables read used the wrong parameter and succeeded with partnerId. Early fixture route restrictions were corrected before retry. Services stopped after the run.

### B44 · Historical gate and limits

[Hosted review](DATA_CORRECTION_REGISTER.md#review-06) accounts for every unassigned invoice and the prior branch-2 advance. No hosted changes or deployment. The 12 invoices and 18 journals overlap. Do not add these as separate defects. Keep T17 and T38 open for acceptance. Remaining checks include hosted operator and branch visibility, closed periods, historical sources, posted driver output, purchase valuation, physical devices, [D03](BUSINESS_RULES_DECISION_REGISTER.md#d03) and independent financial review.

<a id="cycle-07"></a>
## Cycle 07 · Purchasing quantities and document switching

16 December 2026 · Z2-20261216-07 · T21, R06, U01 · Local application, separate hosted trial review. The owner requested further tests, fixes and updates on the existing reviews.

| Concern | Owner and reference | Verification target |
| --- | --- | --- |
| Receipt progress and valuation | BE17, [approved physical return readers](../PURCHASE_RETURN_GOODS_READERS_RECONCILIATION.md), [stock contract](../STOCK_REPORTS_DOMAIN_API_CONTRACT_FREEZE.md), StockReportsService and StockBranchBalanceReader | Subtract approved physical returns exactly once, preserve opening cost, filter positive pending balances and keep page totals consistent. Test date boundaries and report scope. |
| Route identity and feedback | UI22/01, UI22/04, UI26, TaxAdvanceDetailsComponent, GoodsReturnEditorComponent and PurchaseReturnAccessSession | Match the actual goods/view and goods/edit route. Cancel obsolete reads, prevent old fields from surviving a failure, keep discard and write guards, restore retry through the existing screen owner. |
| Pending report output | UI21, ReportPrintService, StockReportPage and the shared wide invoice table print rules | Preserve the shared output session and use the wide A4 layout for the 11-column report. Check the final status and exported totals at both widths. |
| Data readiness | [Correction gate](DATA_CORRECTION_REGISTER.md#gate), BranchService.SelectAsync and purchase source linkage | Check what the trial picker displays and whether old receipts can support a verified order link. Keep ambiguous rows intact. |

### Additional accounting checks planned for this cycle

T03/T07 and T17/T38 · Extend the existing isolated billing cases through InvoiceActionService and SalesReportsService. Compare drafts and postings by recipient, tax box and total. Exercise TaxAdvanceService with the actual AccountingPeriodService, a read-only branch, a closed month and a reopened month. Verify failed attempts preserve the allocation and balance. No change to posting policy or hosted records.

T06 extension · Use the existing 100 daily rental and the two saved discount amounts, 10 and 7. Change the customer's default before approval, then compare invoice, period line and posted debit and credit. Attempt a second approval with the same decision. Keep the approval gate intact.

### B45 · T21 net receipts

Isolated SQL Server LocalDB, three databases and six local files from cycle 05. Five report permissions granted only to the synthetic role. Order 1, item 8, branch 1. Receipts 3 and 5 contributed 6 and 7. Physical returns 1 and 3 removed 3 each. Pending receipt 4 and financial credits 2, 4 and 5 had no physical effect. The API previously reported zero outstanding rows for all three queries. A missing pair of parentheses made the subtraction part of the null fallback. The regression caught 6 instead of 3 after the first approved return. The draft still had 6 and the credit left 3.

After correction the combined result was ordered 10, received 7, outstanding 3, one partially received row in complete, filtered and paged responses. The total also showed 3. A day before the order and a different supplier returned no rows. Order detail remained 100. Purchases detail retained gross receipts 60 and 70. [HTTP observations](evidence/Z2-20261216-07/http.csv) cover before (1–12), after (13–24) and the final build (25–29). The four 400 responses are intentional invalid dates and nonexistent branch checks.

### B46 · T21 stock balance

Before opening, the quantity was 7 with no cost basis. In the isolated fixture only, added opening quantity 4 valued at 50 on 1 January 2026 and balanced journal 200979 (debit 1708, credit 1704). The 15 December opening and close were 4. The next day 4 + 13 − 6 = 11 at 12.50, total 137.50. The 17 December carry and summary matched. This checks the opening-rate calculation only. The first detailed request after restart took 12.504 s. Three warm reads took 394, 390 and 342 ms. Advisory samples only.

### B47 · U01 return navigation

[24 views](evidence/Z2-20261216-07/views.csv) at 390×844, 667×375 and 1440×900. Credit 2 → physical 1 → missing 999991 → credit 5. On HTTP 400 the old 11-character note remained in all three initial views. After clearing state and cancelling prior reads on identity change, all three showed the error with empty notes. Recovery loaded the new credit. No page overflow. The focused test first needed a fixture actor. It then reproduced the stale tab and note and passed with the change, including pending read cancellation. Five purchase return tests passed in Chrome Headless. The launcher warned during shutdown. Final Angular build and ESLint on four changed TypeScript files passed.

### B48 · U04 pending report print and export

The portrait print cut the last status. The shared print rules now use A4 landscape for this report. Clicked Print in the final build at 390 and 1440. Each PDF contained one 841.92 × 594.96 pt page. Identical 75 dpi renders showed all columns and the full status. Both workbooks read back 10, 7 and 3, total 3, one partially received order. [Output hashes](evidence/Z2-20261216-07/output.csv). Browser emulation only.

### B49 · Hosted demo review

[Read-only checks and sample](DATA_CORRECTION_REGISTER.md#review-07). The history contains unresolved stock sources and branch conflicts. Do not repair them by assuming a branch or quantity. No deployment, hosted writes or new financial policy.

### B50 · T03, T06 and T07 posting

The InMemory tests supply an invoice-only approval authorizer and a decision matching each exact source revision. The application approval service posted both drafts. Before approval, neither appeared in the tax return. After approval the correct invoice numbers appeared in box 5 (exempt customer, 168) and box 4 (zero-rated driver, 68). Box 8 showed 236 with zero tax. This verifies the configured classification, not independent fiscal approval.

The existing agreement tests saved discounts 10 and 7 from default and manual inputs. A separate pair consumed those stored amounts on a 100 rental. Changing the customer default from 10% to 25% after generation did not reprice the saved periods. Invoice, line, debit and credit agreed at 90 or 93. Duplicate approval failed. No rescission of the persisted decision was simulated.

### B51 · T17 and T38 cancellation controls

Both funding origins rejected cancellation with branch 10 read-only. Restored the initial fixture scope and used AccountingPeriodService against a closed month. Reversal was blocked, 30 remained and the bridge stayed live. After reopening, the same operation restored 100. Replay left 100 and a new 70 request left 30. The nonrelational provider lacks SQL ownership projections. This test verifies refusal and state preservation, with no claim of a complete restricted-user SQL workflow.

### B52 · Regression and D03

[Backend attempts](evidence/Z2-20261216-07/backend.csv) · [Source checksums](evidence/Z2-20261216-07/files.csv) · Backend 31e1c683 · Frontend 0bba079e.

The initial procurement failure was followed by 65 passes. The first additional tests needed an approval service provider and restoration of the initial branch scope. All three passed after fixture correction. The broader run returned 87/89 because the new discount setup selected a single billing profile from multiple rows. Scoped by customer billing ID 26 and agreement 230. All four discount checks and the full selected rerun passed, 89/89, zero skipped. Runs overlap. Selection covered Billing_ in RentalSettlementPhasesTests and RentalWave2AuditTests, StockMovement service boundaries and permissions, BillSavedDetailTests and PurchasingApprovalRevisionTests. Existing analyzer warnings remain.

On 16 December 2026 the owner [confirmed D03](BUSINESS_RULES_DECISION_REGISTER.md#d03). Retain the current output, grouping and posting. Earlier snapshots showing D03 as pending are historical. T10 retains the conflict check and [print evidence](#cycle-04). The owner also requested a separate local record with [external approval open](PHASE_TWO_EXTERNAL_REVIEW_AR.md).

### B53 · Hosted companion checks

[Sanitized GET results](evidence/Z2-20261216-07/hosted.csv). Trial login at 81 initially returned 503, then succeeded. Current access at 74 took 33.362 s initially and about one second warm. Trial reads used the previously authorized HTTP route. No credential or session is included. An early classification used the wrong invoice family for 199. Matching all six subtype tables identified a limousine invoice. Its actual detail returned 200, tax 50 and total 1050. Miscellaneous 237 has the same total and is a draft. Advances 200 and 201 were posted, awaiting payment and allocated zero.

Hosted bill 11 detail returned 500 on both routes. Allocation returned 200 with 500 outstanding. A read-only SQL check confirmed a dated branch 2 bill with currency 1 and no installment plan. Ran the compiled PR BillService locally with a synthetic read-only branch 2 scope and the encrypted trial SQL connection. Both DetailAsync and DetailWithNavigationsAsync returned 11, one line, total 1000, tax zero and no tracked changes. This matches the local B-09 fix. The deployed build and exact server exception are unverified. Recheck after deployment before showing this screen.

[Statement comparison](evidence/Z2-20261216-07/statement.csv) · Both 3 December debits of 1050 are represented in order as limousine then advance. The initial text date filter missed parsed DateTime values. The corrected comparison returned HTTP 200 for each view and cutoff. At 10 December both were outstanding in full. On 11 December the limousine allocation reached 100 and outstanding became 950. The advance stayed at 1050. Ledger mode retained the original debit with a separate allocation and a fourth transaction. Do not treat the ledger debit as the outstanding amount.

**Local conclusion.** The selected phase two run is complete. The three fixes passed their local retests. [External checks](PHASE_TWO_EXTERNAL_REVIEW_AR.md) and financial acceptance remain open. No deployment, merge or approval of a complete module.

<a id="cycle-08"></a>
## Cycle 08 · Trial deployment and hosted bill 11

16 December 2026 · Z2-20261216-08 · B54–B56 · Owner requested merge, deployment and retest, with external and financial approval explicitly open.

### B54 · Merge and release

Merged [backend #20](https://github.com/hhelwany/SiGma/pull/20) into Test at eb91a95a and [frontend #43](https://github.com/hhelwany/SiGmaAngularFrontEnd/pull/43) into master at 7104abf3. Verified that the resulting trees equal 31e1c683 and 0bba079e respectively. Staged the two affected sites using the project publish functions for HostedDevelopment. The staging build reported 13 C# warnings and seven Angular warnings. No schema change or reconfiguration of other sites.

Web Deploy at about 22:33 and 22:35 Cairo time returned 17 changes for site 74 and 1266 for site 75 with zero deployment warnings. The site 75 entry point changed from main-LDMISHZY.js to main-DVZAH3XW.js. The [14 initial JS and CSS resources](evidence/Z2-20261216-08/assets.csv) served after publication matched the staged files by SHA-256.

### B55 · API and trial data

[Hosted reads](evidence/Z2-20261216-08/bill11.csv) · Login via 81 and read-only ERP access at 74. First current-access read took 27.067 seconds. Bill/GetById/11 returned 200 in 2882 ms and 836 ms on repeat. The navigation variant returned 200 in 922 ms. Both found one line for branch 2, total 1000, tax 0. The journal had two lines totalling 1000 debit and 1000 credit. The previous 500 did not recur.

The allocation chooser correctly refused a new allocation (409). Read-only reconciliation showed posted bill journal 69, posted matching journal 117 for 500, and pending debit note 29 reserving 500 with unposted journal 89. Outstanding is 500. Available to allocate is zero. No financial write, posting, cancellation or data repair performed.

### B56 · Published screen

[Chrome views](evidence/Z2-20261216-08/views.csv) at 22:36 Cairo time. Signed in through the hosted login form and opened Bill/details/11 at 1440×900. Reloaded at 390×844. Both detail responses succeeded and reported canAllocate false. The detail fields and 1000 total were visible with no horizontal page overflow. This resolves the hosted B-09 demo exclusion for this document. Viewports were emulated. [External review](PHASE_TWO_EXTERNAL_REVIEW_AR.md), independent financial sign-off for both phases and the other historical exceptions remain open.
