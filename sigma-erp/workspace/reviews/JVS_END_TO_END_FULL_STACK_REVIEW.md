| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Reviewed | 2026-12-13, current working trees including local edits |
| Scope | Journal Vouchers, financial document shape 08, backend pattern 3, register, editor, related dialogs and posting consumers |
| Baseline | Angular b4811f7b and .NET 951e9dbb plus uncommitted changes. Initial read-only snapshot before the implementation below. |

# Journal vouchers from entry to settlement

Start with a manual entry or a journal created by a source document. A clerk can find a voucher, inspect its origin or prepare a balanced draft. A reviewer decides whether to post an eligible manual draft. Posted lines feed accounting reports and can become settlement targets. Removal, return to draft and permanent void have different consequences. The findings below follow these operations through the actual writers and readers.

**Current disposition** — The [implementation verification](#implementation-verification) records the changes, tests and remaining acceptance work. The findings, line numbers and original review checks below describe the pre-change snapshot. The [closed review](JVS_FULL_STACK_REVIEW.md) describes an earlier revision.

## Findings and acceptance cases

Line numbers refer to the local snapshot. The abbreviated paths used below are linked in [Source map](#source-map). Examples describe reproducible source paths, not transactions executed against a database.

### 1. High — starting from a supplier bill can consume a pending debit note reservation

**Evidence.** A payable of 100 with 60 reserved on a pending debit note has 40 available. Starting from a manual debit, the Bill option uses `OutstandingDocumentsAsync` and `BillPayableCapacityReader.ReadBalancesAsync` (JV service 975–1003, capacity reader 51–86). The reader subtracts pending note inputs as well as posted allocations. In the opposite direction, start at the same bill's generated, approved and posted credit line. List eligibility and `ReadAllocationLinesAsync` (214–215, 738–851) subtract ledger-effective allocations only. The manual debit is a candidate under `JournalSourcesAsync` (1017–1075). The public writer passes no staff constraint (1359–1362), and its final target check (1579–1588) again subtracts only ledger-effective allocations. The currency guard does not supply a bill reservation check.

**Consequence.** A matching debit of 100 can pass these checks despite 60 being reserved. The debit note rechecks its own capacity on approval and can subsequently fail with `BillAllocationCapacityChanged` (DebitNoteService.cs 427–435). This is a reservation conflict. No double posting or affected production row was observed.

**Correction and acceptance.** Resolve the real bill and unique payable line on both paths. Apply the same available balance on read and under the write lock, or explicitly disallow the unsupported direction. From each direction accept 40, reject 40.01 and 100, then verify the pending 60 can still be approved. Repeat after release, with two sessions, and with a different supplier, branch and account. Do not auto-delete reservations.

### 2. High impact — using a customer deposit posts accounting documents from an ordinary allocation dialog

The picker maps a held liability credit to a deposit (JV service 814–881). The dialog keeps the generic Allocation title and Save label (allocation HTML 1–9, 18–54). A date and notes appear for deposit use. The submit path (allocation TS 282–306) switches from ordinary `JournalVoucher/Allocate` to `CustomerDeposit/Use/{id}`. The latter validates invoices, debits the deposit liability, credits customer receivables, posts a new journal, creates an approved receipt and records usage (CustomerDepositService.cs 945–1015). Normal allocation only adds links (JV service 1590–1612). The extra use grant is present. The financial effect is absent from the JV instructions and generic save action.

**Decision needed.** Confirm that this shortcut should remain within JVs, given the previous no-new-journal contract for ordinary allocation. If retained, name the operation and disclose the date, amount, new posted journal and receipt before commitment. Verify no effect on cancel, a single use on success, correct remaining deposit and invoice, and denied use without the additional grant. Reconcile network ambiguity before retry. This is not evidence of a duplicate posting.

### 3. High impact — approval and allocation can lose cents in transport

The register and journal dialog have exact text contracts. The allocation line and ordinary source models expose plain decimal JSON values, and the approval amount is also a plain decimal. See `JournalVoucherAllocationLineVM.cs`, `OpenReceiptForAllocationVM.cs`, `JournalVoucherApprovalVM.cs`, API Program.cs 40–47 and Angular models/allocation.ts. The dialog converts the parsed number to a string before making integer units (127–149). That conversion is too late to restore lost digits. The ledger supports decimal(18,2). A standalone JavaScript check of `JSON.parse("1000000000000000.01").toString()` returned `1000000000000000`. This demonstrates representational loss, not a measured incorrect database write.

Extend exact text through the affected producer, shared consumers, validators, summary and export. Preserve numeric database calculations. Test one cent, a large amount ending in .01, full settlement and approval display. Check shared staff and deposit consumers before changing the type. The existing exact-read freeze explicitly covered the register and journal dialog only.

### 4. Medium — refresh and retry retain an obsolete target balance

For ordinary lines, choosing a target stores the original line. Refresh calls `loadSources()` and Retry uses the same branch (allocation HTML 39, TS 85–91, 198–217, 230–280, 313). Neither reloads the target. If another session consumes 70 of 100, an entered 60 can still look valid. The server rechecks capacity and rejects it. Returning to the picker alone also retains the initial lines. The deposit path separately reads fresh availability.

Reload the target by stable detail ID as well as its sources, preserve input and show a conflict if the target disappears or shrinks. Verify 30 is shown, 60 remains visible but unsavable, and no stale response replaces the current selection. This is outstanding item A4 in the [allocation review](JVS_ALLOCATION_FEATURE_REVIEW.md).

### 5. Medium — a foreign draft can advertise an approval that must fail

`GetApprovalAsync` computes `CanApprove` from pending state, source links, allocations and period (approval service 66–90). It omits currency. When the policy gate permits the native decision, the shared approval panel trusts this flag. `PostAsync` always checks the base currency (resolver 426–439, 634–645). A foreign draft can therefore be offered approval and then fail. Preserve the posting block. Align the read flag and explain why on the list dialog and View tab. Test a saved foreign draft in an open period with all grants, then an otherwise identical base draft.

### 6. Medium — the source column identifies unrelated IDs as bookings

The Booking ID column shows `source.bookingId` and exports it (allocation HTML 89, TS 105, 163–168, en.ts 6685). The server puts a Job ID there for JV sources and an Agreement ID for receipts and credit notes (JV service 1071, 1130, 1178). An aggregated JV uses the first line's job. Distinguish job, agreement and booking references or suppress an unsupported value. Verify two different jobs on one journal and a receipt linked to an agreement. Account code also remains unavailable in the picker despite the earlier A5 evidence. The label only contains the account name.

### 7. Medium — URL restoration can reverse an end-only date filter

List TS 245–252 removes null endpoints before building the initial filter, then requests without the validation used by Search (267–268, 295–305). For `?toDate=2026-12-10` the single remaining date moves to index zero. `parseDateRange` treats it as the start. The server applies the resulting lower bound (JV service 166–174). A reversed URL range also bypasses Search validation. Preserve positions and validate before the first request. Test missing, invalid, reversed, cleared, equal and cross-month endpoints and direct links. A complete valid range uses an inclusive final day.

### 8. Medium — printed report omits applied criteria

The request sends posting group, minimum amount and asset. The context builder omits all three (list TS 298–299, 398–412). The report prints that context (list HTML 103–115). A report restricted to one asset can look unrestricted. Preserve the applied snapshot and include these values even if an option label is unavailable. Verify printed output after changing a form value without rerunning Search. Detailed Excel also omits vehicle identity despite its presence on saved details. Confirm whether the vehicle dimension is required for this export.

### 9. Medium — source eligibility and query cost diverge

The source picker checks ledger compatibility for receipt and credit-note candidates, but the sales agreement or quotation restriction is applied only during save (JV service 908–951 vs 1500–1524). An otherwise matching sales receipt may appear for a manual debit and then fail with `ReceiptReceivableChanged`. Apply the same eligibility rule when listing candidates, preserving the final recheck. Batch the document, journal, detail and reservation reads. The current loop can add four serial queries per qualifying receipt or credit note. The writer repeats reads per chosen source under the allocation lock. Measure empty, 10 and 100 source cases. No timing is inferred from query counts.

### 10. Documentation and decision conflicts

- The [JV contract](JVS_DOMAIN_API_CONTRACT_FREEZE.md) excludes generic opening targets. The [opening review](OPENING_BALANCES_FEATURE_REVIEW.md) also excluded opening sources before exact line identity was available. The current generic path supports both directions with detail identity. Only the partner-specific path explicitly rejects an opening target at line 1400. `JournalVoucherSaveTests.cs:166–207` covers both directions in source. The guide permits them at lines 29–30 and prohibits them at 47–48. Confirm the intended rule for each direction and keep the distinct staff and held-deposit cases separate. Do not change stored links based on the old wording.
- The guide states that the first line opens automatically. The actual picker requires Select even for one line, followed by Edit (allocation TS 198–218 and spec 198). It also describes a cost center below Sub Lookup while the current create table uses a conditional column (details TS 216–239 and HTML 138–149). Reconcile both languages and explain the deposit effect in finding 2.
- The access package allows Create plus lookups without an explicit View grant. Save and Save & Print both navigate to View after cleanup (details TS 1091–1101, HTML 251–252). Verify whether a create-only role is actually issuable. If it is, provide an accessible outcome and restrict Save & Print appropriately. This is a conditional risk, not a confirmed access failure.

## Workflow and state machine

| Surface and actor | Action and preconditions | Writer, stored outcome and reader |
|---|---|---|
| Clerk, register | View, filter, open a saved record | Reads current state and server eligibility. No financial mutation. View and legacy details routes are read-only. |
| Clerk, Create | Enter date, branch, currency, balanced lines, optional documents | AddJournalCoreAsync 326–367 sets manual JV type, Pending (1), unposted, not generated. Resolver assigns fiscal year and number. Save & Print reads the saved ID. |
| Clerk, Edit | Current manual Pending, no void, posting, active allocation or external ownership, open original period, matching version | UpdateJournalCoreAsync 373–469 rechecks new date and references, reconciles owned children and saves. Stale version returns conflict. A draft after unapproval may be edited but retains history. |
| Reviewer, approval dialog or View tab | Policy and native ManageApproval, eligible manual Pending, open period, no allocation or external source | Approval service 98–146 calls PostAsync. Resolver checks period, currency, references, accounts, centers and balance, then Approved (0) and posted. History saved in the same write. See finding 5. |
| Reviewer, rejection | Eligible manual Pending with trimmed reason 1–500 | Rejected (2), unposted and terminal. No ordinary edit, delete, approve or allocate. Distinguish the posting label “Draft” from rejected approval status when displaying this combination. |
| Reviewer, unapproval | Approved and posted manual, original period open, no protected use, mandatory reason | UnpostAsync returns to Pending and unposted, preserves decision history. Older approval endpoints delegate to the same service. |
| Clerk, Delete | Pending manual unposted, no history, source, void or active allocation | RemoveJournalCoreAsync 584–625 removes the owned details, documents and header. It does not require the open-period guard used for edit. Verify physical file retention separately. |
| Authorized operator, Void | Approved posted manual, no protected use, matching open fiscal year and month, reason and server actor | VoidCoreAsync 643–696 stamps void, actor and UTC time. Keeps number, lines and posted flag. No reversing journal. Financial readers exclude voids. |
| Source-owned or opening journal | Read, print, inspect journal or log, navigate only to an unambiguous authorized source | Manual lifecycle changes blocked by generated flag, type, opening subtype and persisted references. Approval policy and source history remain distinct. Settlement has its own rules, see 1, 2 and 10. |
| Settlement operator | Approved, posted, live, base denomination, no revaluation, linked party, positive capacity, matching opposite account and direction | Ordinary writer validates selected IDs, units, duplicates, branch, source and target. Splits across eligible source detail IDs in ID order. Invoice and bill own the target side. A partial allocation leaves residual capacity. A held deposit uses the separate writer in finding 2. |
| Accountant, downstream reads | Journal dialog, operational journal report and posting-based reports | Journal dialog reads original base lines ordered by ID, including readable drafts and voids. AccountReportsService.cs 2375–2381 filters posted, unposted and void separately. AccountReportHelper.cs 359–360 and 405–406 require posted and nonvoid. |

Approval, posting, void, ownership and allocation balance are independent. The first three are stored flags. Effective ownership uses stored type, generated flag and actual links. Remaining capacity and allowed buttons are derived. A posted record labelled Pending can enter posting-based reports while being ineligible for generic allocation. The [December 7 group review](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md#stored-data-reconciliation) found 23 such nonvoid headers among 66 live headers in one experimental subscription. This is historical evidence only. Reconcile source, history, posting and ledger effect before any correction. No current count or repair is claimed.

## Contracts and implementation checks

### Register, output and navigation

| Rendered column or consumer | ListVM property and behavior |
|---|---|
| Row actions | Id, IsPosted, IsGenerated, CanEdit, CanDelete, CanVoid, CanAllocate, SourceKind, SourceId plus status and access. Server flags do not replace write checks. |
| Number, date, subtype | No, Date, VoucherSubType. Number opens View. |
| Jobs | JobNos from distinct saved line jobs, no scalar sorting or filtering. |
| Amount | Amount, sum of live same-tenant base debits as exact decimal text. Search minimum uses scale 2. |
| Branch, approval, void | BranchName, ApprovalStatus, IsVoided. The posting flag is separate from approval. |

Search keys match `no, branchId, fromDate, toDate, postingGroup, approvalStatus, minAmount, voucherSubType, assetId, voidedOnly, grid`. True void-only restricts results, false leaves all. Branch defaults to current branch when permitted. Branch and asset are optional, sanitized on loss of access. The period starts and resets to the current month with a clearable two-month picker. See finding 7. Paging uses request page and size, 1–100 on the server, filtered count before slicing, scalar sort whitelist and ID tie-break, default descending ID. The list corrects an empty out-of-range page. Full report and normal export fetch all pages of the applied query. Detailed Excel loads saved details with concurrency four, checks IDs, restores order and aborts on failure. One request per document is expensive and reads do not establish a single database snapshot. The journal dialog uses two lightweight reads with retry, separate from print and detail. Log reads the journal and related owned identities.

### Editor, validation and persistence

- Create shows date, branch and currency with a compact line table, documents and no approval tab. Asset, posting group and vehicle are intentionally sent as null by the current Create implementation. Edit exposes additional dimensions. View carries saved labels, approval, posting and audit information. The broader API supports the fields absent from Create. Confirm parity if entry of these fields at creation is required.
- Line payload includes ID on updates, account, partner, sublookup, description, debit, credit, job, vehicle, branch and center. One side must be positive and the other zero, no negatives. Sublookup and description limits are 150 and 1,000. Eligible posting accounts are active leaves. Party choices follow account links and kind. Contact persons are excluded. Staff and vehicle have additional checks. Account changes clear dependent selections. Defaults and required cost centers are resolved by account and enforced at save.
- The selected date drives currency lookup. The effective rate date may be earlier. Preview freezes the draft, checks target, identity and version, and applies accepted amounts together. Cancellation restores the existing date and currency. Save checks the latest quote or preserved snapshot. Base and original totals must balance independently. A rounded-to-zero positive line is rejected. Original amounts are not reconstructed from missing history. No automatic balancing line or independent VAT calculation is owned by manual JV.
- The document number generator consumes the latest JV prefix, branch code, year-month and numeric length settings. It defaults to JV and four digits and uses the tenant's JV counter for new entries. There is no settings write. Current account links, fiscal year/month, money policy, currency rates, branch grants and approval configuration affect downstream actions. No consumption of the settings catalog's bill/JV import tax switch was established in the local CSV path. A settings label alone does not authorize tax generation.
- Import reads a local file up to 2 MiB, checks the header, up to 5,000 data rows, field syntax, amounts and known references, and confirms before adding drafts. Balance is checked on Save. No upload-to-import endpoint or automatic posting. Validate malformed quotes, non-Latin names, per-line dimensions, cancellation and the placeholder row with partially entered values.
- Update maps scalars and explicitly ignores collections in AutoMapper. Live children are projected for this tenant. Reconciliation rejects duplicate or foreign positive IDs, adds new rows and removes omitted rows. Document rows carry type, number, issuer, issue and expiry dates, international flag and file. Upload and cleanup have separate grants. Draft exit checks dirty state and discarded uploads. Save marks the commit before cleanup. Retry should repeat cleanup only. Physical private-file access, retention after removal and server-side storage were not exercised.
- Header row version, the allocation write boundary and currency write lock protect distinct operations. They do not establish that a reviewer still sees the last version of a pending draft. Native decision payload carries status and reason, no displayed row version. Check two-session edit versus approval with the configured workflow and with manual approval. No bypass is asserted.

### Access, loading and shared owners

The route is loaded from pages/routing.ts 1369 onward. Routes are root, create, view/:id, details/:id and edit/:id with deactivation guards. The access policy at 603–607 separates View and policy access from Create and Edit packages. Packages require branch, job, customer, supplier, posting accounts, cost center, asset, currency and financial policy grants. Edit adds View and Update. Optional asset and branch filters have independent lookup grants. Separate grants cover PreviewCurrency, Log, Journal, Void, Delete and ManageApproval. Allocation reads require View, AllocationLines, AllocationSources and currency policy. Saving adds Allocate. Deposit use adds deposit context and write grants. See finding 10 for the post-save route.

API Program.cs installs the approval, permission and legacy write filters. DocumentApprovalEndpointRules maps approval read to View and native decisions to ManageApproval. DocumentApprovalActionFilter authorizes the operation, evaluates the approval gate, enriches workflow state and can suppress native decisions. The approval source reader excludes generated JVs from its own workflow. The shared panel distinguishes workflow steps and native actions. Final posting belongs to the resolver. Confirm active-policy, disabled-policy and generated-source cases with real roles. Branch write validation for headers and lines is present in SiGmaDbContext.BranchAccess.cs. Runtime tenant isolation, branch combinations, restricted accounts and altered grants need role fixtures.

| Read family | Lifetime and evidence |
|---|---|
| Register, detail, journal, log, approval, report and allocation | Operational requests. List uses switchMap, editor uses route version and identity, dialog uses request version and ID. No authorization or available balance is trusted as a permanent cache. See finding 4. |
| Branch, job, customer, supplier, currency | Shared lookup bindings retain selections and watch refresh. Create defers jobs and party choices until needed. Edit hydrates saved options and reads a larger set. Validate background failure and grant restoration. |
| Asset, cost center, posting account, vehicle, staff | Direct or on-demand feature reads. Check optional grants and failed reads individually. No assertion of global cache behavior for unrelated services. |
| Currency policy, rate preview, deposit use context | Policy or operational snapshots, refreshed or explicitly requested. Preview uses navigation read-only context and suppresses the success toast. |
| Progress and error feedback | List, lookup and detail use the page loader. Dialog uses local state messages. API service opts out of global error messaging for local handling. Application HTTP registration uses token, error and navigation interceptors. Check a single indicator, one success notification, failed envelopes, transport errors, retry, sign-out and lost responses at runtime. |

Shared owners include DataTable, EditorDialog, EditorTabs, EditableRows, editable collection table, allocation header, DocumentApprovalCycle, DocumentJournal, form feedback, money display and ReportPrintSession. Allocation shares header and layout while retaining its line picker, filter and deposit behavior. No extraction or source edit was made.

### Overrides and performance

| Operation | Base comparison, caller and source conclusion |
|---|---|
| GetManyAsync, ApplyGridFilters | Keep specialized projection, scalar amount filters, job sets, source resolution and eligibility over generic Service.cs 905–961. List and all-pages consumers trigger count, page and related batch reads. Measure query count and plans with branch and amount filters. |
| DetailAsync | Keep currency, source and state enrichment over generic detail at 511. View reads policy and detail. Detailed export multiplies this work. Inspect row growth when both attachments and lines are numerous. |
| AddAsync, UpdateAsync | Keep financial validation, locks, full snapshot and version over base 37 and 94. Create starts with branches, accounts, currencies and policy. Edit starts with detail then the lookup batch. Foreign preview adds a round trip. Per-dimension FK checks are batched. |
| RemoveAsync | Keep ownership, history, allocation and child deletion checks over generic removal at 962. Measure the guarded transaction and list refresh separately. |
| HandleActiveAsync, UpdateListAsync | Keep protections over generic activation at 987 and bulk update at 78. Simplify the repeated opening check at 99–109 after the earlier guard at 85–89. No register action requires bulk update. |
| Approval wrappers and auxiliary endpoints | Keep compatibility delegation to one decision method. Journal, log, preview, allocation and void have separate contracts. Simplify redundant posted and amount checks in AllocateCoreAsync only during an authorized change. Preserve the staff entry point and its extra guards. |
| Allocation and outputs | See findings 4 and 9. Opening the picker joins policy and lines, selecting a line then fetches sources. All-pages output holds all rows in memory. Profile 1, 100 and 1,000 vouchers and mixed source counts before proposing an index. |

No measured SQL plan, duration or row distribution supports a new index yet. Check existing FK and approval-history indexes and capture logical reads for the two allocation detail IDs before proposing one. Additional indexes would add storage and write cost. No migration, compatibility layer, backfill or rollback operation is proposed for a review.

## Reference reconciliation and responsive checks

The initial references were the project workflow, [review map](../../master/01-governance-and-review-principles.md#planning-a-review), [workflow and decisions](../../master/04-required-decisions-artifacts-and-contract-invariants.md), Master5 topics 05/02 and 05/03, [coverage](../../master/07-end-to-end-reconciliation-and-final-report.md#coverage-of-a-screen-review), Master8 current-state rules, UI screen catalog and shape 08, UI17/03, UI19/01, UI29, UI30 item 39, backend preamble and BE15/02. The recipe drift check passed. The phase 6 comparison list informed this review. See the [feature contract](JVS_DOMAIN_API_CONTRACT_FREEZE.md), [access amendment](Authorization/JOURNAL_ACCESS_ADOPTION_CONTRACT_FREEZE.md), [currency draft amendment](CURRENCY_JOURNAL_DRAFT_CONTRACT_FREEZE.md), [exact reads](CURRENCY_JOURNAL_READS_CONTRACT_FREEZE.md), [group corrections](JOURNALS_AND_ADJUSTMENTS_CORRECTIONS_CONTRACT_FREEZE.md), [settings catalog](../../references/settings/FIELD_CATALOG.md) and [current state](JVS_CURRENT_STATE.md).

Reviewed the [Speed guide](../../references/speed-analysis/README.md), [cycle map](../../references/speed-analysis/2026-10-28/workflows/00-review-cycles.md) and [JV explanation](../../references/speed-analysis/2026-10-28/sidebar/18-vouchers/screens/12-jvs.md). Then inspected the 2026-10-28 extracted route R0317 and relevant declarations and calls under readable/controllers, especially C1364 index, C1362 createOrEditModal and C1361 createAllocationJv, with the C1360–C1369 and C1387 action search. No new screenshots were supplied. The historical screen evidence in JVS_FULL_STACK_REVIEW.md and JVS_ALLOCATION_FEATURE_REVIEW.md is secondary. Local posting rules, branch grants and deposit policy cannot be settled by generic Odoo examples. No external product rule was imported.

| Functional evidence | Sigma result |
|---|---|
| Register, location, optional period, approval, subtype, amount, void, actions | Broad match with local branch, dates and advanced filters. URL and output exceptions in 7–8. Speed default ordering parity was not established. |
| Entry, dimensions, files, totals, import and print | Partial. Local routed editor, CSV and integrated attachments differ from the Speed modal and spreadsheet import. Speed lookup names do not establish required Sigma dimensions. |
| Approve, unapprove, delete, void, view, journal, report and exports | Matched core actions with local workflow and permissions. Batch approval, clone, fine and toll detail shortcuts and separate print templates were not found as JV actions. They have no confirmed mandate in the frozen JV contract. |
| Allocation line selection and source amounts | Explicit picker, source date, amount, already allocated, due, entered total and remaining exist. This addresses A2 and A3. Bill reservations affect Due but Reserved is not separately displayed. A1 remains for receipt and credit-note reads. A4, A5 and A6 are covered above. |

| Screen and widths to verify | Source expectation | Pending visual evidence |
|---|---|---|
| Register and advanced filters at 360, 600, 829, 830, 831, 1024 and 1440 px of available width | Auto-fit tracks below 830 and explicit tracks above, with 220 px period. Number, optional branch, period, approval and subtype precede advanced posting group, minimum, optional asset and void. | Check both full dates, calendar, hidden-branch variant, applied values, wrapping and button reachability. |
| Create, Edit, View, documents and approval at 360, 639–641, 719–721, 900 and 1280 | Compact create header changes at 640, ResizeObserver changes action placement at 720. Saved line grid includes additional dimensions. Editable table and tab panels own scrolling. | Test center column appearance, long Arabic labels, amounts, foreign quotes, files, errors, keyboard traversal, focus and dirty exit. |
| Allocation picker, sources and deposit at 360, 459–461, 639–641, 799–801, 1080 and 1200 | Shared allocation header uses four, two or one columns at 800 and 460. Picker has a 640 rule. Sources use 900 or 1120 minimum table widths. | Verify internal scroll, sticky header, focus, hidden filtered entries in totals, disappeared source, selector and footer actions. |
| Journal, approval, log, void and report dialogs, print | Shared dialogs, report table, local progress, print-only rendering and print session. | Resize continuously through narrow, intermediate and desktop widths with sidebar open/closed. Verify Escape, focus return, totals, page breaks, context and all rows on paper. |

All visual checks remain pending in Arabic RTL and English LTR, light and dark themes. Source inspection is insufficient to certify no clipping, focus loss or duplicate progress. The guide is registered through UserGuide/content/record-list-topics.ts and the journals grouping in invoice-guide.ts. The topic covers entry, permissions, decisions, import, output, allocation and errors. See finding 10. Menu visibility for each role remains pending.

## Source map

Paths below identify inspected sections and symbols. Line anchors refer to the working tree on the review date.

- Angular [list](G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/list/list.component.ts), [editor](G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/details/details.component.ts), [allocation](G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/allocation/allocation.component.ts), their HTML and SCSS, allocation spec, details diff, journal-voucher.routes.ts, journal-voucher-access.ts, models/allocation.ts, models/create.ts and services/journal-voucher.service.ts.
- Angular app.config.ts, pages/routing.ts, shared/authorization/route-access-policy.ts, shared/utils/date-utils.ts, shared/components/document-approval-cycle, shared/components/allocation-header, CustomerDeposit/services/customerdeposit.service.ts, i18n/vocabs/ar.ts and en.ts, [user guide](G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/UserGuide/content/journal-vouchers-topic.ts).
- API Program.cs, JournalVoucherController.cs, SiGmaControllerBase.cs, PermissionEndpointResolver.cs, PermissionPrerequisites.cs, DocumentApprovalEndpointRules.cs, DocumentApprovalActionFilter.cs, DocumentApprovalSource.cs, DocumentApprovalOperationAuthorizer.cs and DocumentApprovalSourceReader.cs.
- Business [JV service](G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/JournalsAndAdjustments/Journals/JournalVoucherService.cs), its Approval, Journal and Currency partials, CustomerInvoiceAllocationReader.cs, JournalVoucherResolver.cs, JournalNumberGenerator.cs, JournalVoucherAllocationQueryExtensions.cs, [capacity reader](G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/PurchasingAndSuppliers/Bills/BillPayableCapacityReader.cs), DebitNoteService.cs, CustomerDepositService.cs, JournalReportSourceResolver.cs, AccountReportsService.cs, AccountReportHelper.cs, Services/Shared/Bases/Service.cs, JournalVoucherProfiler.cs and JournalVoucherDetailProfiler.cs.
- JournalVoucher list, detail, allocation and approval view models. FinancialNumberPolicy.cs and DocumentApprovalCatalog.cs. EF JournalVoucher, detail, allocation and approval log configurations, SiGmaDbContext.BranchAccess.cs and SiGmaDbContext.AllocationCurrency.cs. JournalVoucherSaveTests.cs cases for opening lines, deposits and customer or supplier documents. Tests were inspected as evidence of intent.

## Original review verification and handoff

| Check | Result |
|---|---|
| Phases 0–6 | Discovery, existing contracts, register, editor, transitions, wiring and reconciliation reviewed. No new contract frozen. No source or data repair. |
| Angular | Angular compiler API read tsconfig.app.json with no emit, strict templates, roots journal-voucher.routes.ts and journal-vouchers-topic.ts. Zero diagnostics. This excludes a production bundle and unrelated screens. |
| Translation inventory | Static TypeScript AST and template scan found all 149 distinct literal journalVoucher keys in both locales. Dynamic combinations and wording still need review. |
| API | `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore --nologo -o G:\test\sigm-ang\.verification\jvs-review-1213\api -v:q -clp:ErrorsOnly` succeeded with 0 errors and 13 warnings. The incremental rerun with minimal logging succeeded with 0 errors and 0 warnings. The first warning details were suppressed and cannot be classified from the incremental run. |
| Source and diff | Scoped diff checks for existing JV changes in each application repository showed no whitespace errors. Existing CRLF warning for JournalVoucherSaveTests.cs. New untracked CustomerInvoiceAllocationReader.cs and shared allocation header are dependencies of the reviewed working tree. Verify inclusion when packaging. |
| Tests, lint and runtime | No application tests or lint run during this read-only review. No browser, application, SQL, migration, data change, commit, push or deployment. No subagents. The build output is isolated from source. |
| Acceptance data | Prepare two branches, restricted and full roles, open and closed periods, independent manual and source-owned entries, a foreign rate before the voucher date, a multi-job entry, a held deposit, eligible customer invoice, supplier bill with pending note and concurrent sessions. Repeat the numbered cases, check ledger totals, history, audit and report inclusion after each transition. No automatic historical correction. |

Only review documents changed during the initial review. Suggested documentation commit — `docs(jvs): record end-to-end review and settlement acceptance cases`.

## Implementation scope agreed on 2026-12-13

The owner requested the reviewed changes. The implementation keeps the current two-way opening allocation behavior supported by JournalVoucherSaveTests and the separate staff restriction. No new grant or posting path is introduced. This preserves observed behavior pending an explicit change to the older opening rule. The existing held-deposit shortcut must disclose its effect and require confirmation.

| Concern | Owner and reference | Required result |
|---|---|---|
| Financial entry and posting | UI08 shape, BE8/15, InvoiceService write boundary, JournalVoucherResolver | Keep server authority, tenant, branch, lock, matching and state guards. Share BillPayableCapacityReader for supplier targets and sources. Batch ledger and sales checks without parallel EF calls. |
| Amounts and approval | UI19/01, exact reads amendment, MiscellaneousInvoiceController, DocumentApprovalCycle | Use exact JSON strings only for JV read endpoints. Preserve the staff wire contract. Align the approval flag with posting currency. |
| Editor, allocation and actions | UI9/13/14/22/28, Workshop Job editor, EditorDialog, ConfirmationDialogService | Preserve typed selection, dirty protection, grants and translations. Refresh capacity and retain amounts. Confirm deposit effects with amount and date. |
| Register and output | UI4/17/20, list-query, date-utils, Job list pattern | Reject malformed route periods, include applied filter context and identify job and agreement separately. Update guide and scoped tests. |

No database shape, historical balance, existing grants, approval engine or accounting entry direction is changed.

## Implementation verification

2026-12-13. The JV, Bill, Receipt, Payment, credit and debit note, deposit and staff templates reuse the allocation header. They retain separate components and document-specific rules. This change concerns JV and the optional approval explanation. It does not merge the other screens.

| Finding | Implemented behavior |
|---|---|
| 1 | The JV service uses BillPayableCapacityReader for the payable target as well as the Bill source. The locked save checks available capacity again. With 60 pending against 100, both directions accept 40 and reject 40.01. |
| 2 | The held-deposit action requires confirmation showing date, amount, currency, receipt creation and journal posting. Cancel keeps the proposed entry. The existing posting direction and writer remain unchanged. |
| 3 | The JV approval and allocation source responses preserve decimal text through scoped serialization. The UI checks exact units. The controller test includes 1000000000000000.01. Staff responses keep their contract. |
| 4 | Refresh and retry reload the regular target and source balances. Missing or exhausted rows cannot be saved. Proposed amounts survive the refresh. |
| 5 | The server suppresses approval for a foreign draft blocked from posting. The approval panel can display the currency explanation. |
| 6 | The picker shows account code and name. Job and agreement identifiers have separate labels. |
| 7 | Incomplete, invalid or reversed route dates require correction or reset before loading or exporting the register. |
| 8 | Print context includes asset, posting group and minimum amount. Detailed Excel includes the vehicle. |
| 9 | The picker and locked save share batched source eligibility, including sales receipt links. A reservation found through multiple identifiers counts once. SQL execution plans and query timings remain unverified. |
| 10 | Both guide languages describe selection, editing, cost center, opening balances and deposit effects. Create-only users can save and start another entry. Printing and navigation to View require View access. |

The active opening-balance tests support generic settlement in both directions. The separate staff restriction remains. Owner confirmation is pending on the discrepancy with the older freeze. No permission, schema or historical data changes.

| Scoped check | Result |
|---|---|
| API | `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore` with isolated output succeeded with 0 errors and 13 warnings outside the edited files. |
| Backend | 14 of 14 passed with `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter FullyQualifiedName~JournalVoucherSaveTests`. The ordinary test build failed on the missing type `updateauth` in RequiredExecutionBranchMigrationTests.cs. The passing run used an isolated OutDir and `-p:CustomAfterMicrosoftCommonTargets=G:/test/sigm-ang/.verification/jv-test.targets` excluding only that file. The project was unchanged. |
| Angular | 90 of 90 passed in ChromeHeadless with `ng test --watch=false` for JV components and document-approval-cycle using .verification/jv-partner-karma.cjs and tsconfig.jvs-implementation.spec.json. Strict Angular no-emit compilation of JV routes, guide and both vocabularies reported zero diagnostics. ESLint passed on 16 edited TS and HTML files. |
| Remaining acceptance | Exercise the running application with branch and role restrictions, real SQL and concurrent settlement attempts. Inspect Arabic RTL, print and Excel output. No full suite, production deployment, database writes, subagents, commits or push. |

Suggested commits by repository

- Backend — `fix(jvs): respect bill reservations and align allocation and approval reads`
- Frontend — `fix(jvs): refresh settlement balances and confirm deposit posting`
- Documentation — `docs(jvs): reconcile end-to-end findings and scoped verification`
