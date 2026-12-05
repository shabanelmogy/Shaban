| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date and boundary | 2026-12-04. PLAN-00, source review and plan only. The first correction slice is ready. Conditional slices have separate entry gates below. |

# Receipts parity with Speed

## 1. Outcome, current state and scope

From the Receipts list, a user should be able to find a saved receipt, identify what is available to allocate, and enter the appropriate receivables or charge-types action. From Create/Edit, the user should see the source documents, amount already allocated, new allocation and balance, correct errors, save a draft, and print the saved document. Use the five supplied images as visible requirements. Use the existing Sigma financial document shape (UI08, BE15 pattern 3), routed editor and shared controls. Tier M for planning this screen. Reclassify a downstream change that alters ledger or import ownership before implementation.

The [screenshot review](RECEIPTS_SCREENSHOT_FEATURE_REVIEW.md) inventories R1–R8. The [previous plan](RECEIPTS_MAINTENANCE_EVOLUTION_PLAN.md), [Receipt domain/API freeze](RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md) and [currency freeze](CURRENCY_RECEIPT_SELECTION_CONTRACT_FREEZE.md) govern existing behavior. This plan covers subsequent parity work and leaves those dated decisions intact. Out of scope are a Transportation module redesign, creating invoices from generic receipt allocation, changing exchange-rate or card posting policy, redesigning journal allocation globally, and reproducing Speed styling.

## 2. Reference evidence and screen readiness

References are under the documentation root. The Speed explanation is the 2026-10-27 guide and its archived original pages. The client cycle is 2026-10-28, Vouchers / Receipts R0304. Odoo 19, pinned 2026-11-02, payments.rst distinguishes later use of on-account credit from paying an invoice. It provides no separate charge-split accounting rule.

| Surface | Speed evidence | Sigma today and parity decision |
|---|---|---|
| List, search and output | Receipt.PNG and C1424. Nine business filters, Search, report, Excel, party search, allocation marker, separate actions. Initial date range is today and the preceding 29 days. | Most filters/actions and full filtered outputs exist. The owner rule in [UI17 date ranges](../../ui/17/03-date-ranges.md) sets current month for fresh and Reset; the review treats Speed's rolling period as an intentional difference. Preserve explicitly restored dates and the all-dates choice. Enable name/code search in the existing eligible party picker. Fix the booking-only cell, filter, ordering and output (R4). Keep additional Sigma currency, approval and void indicators. |
| Create, edit, print | Receipt1.PNG, Receipt2.PNG, C1419. Party/context, payment, currency, amount in words, detail, additional detail, candidate rows, attachments, totals and Save and Print. | Keep canonical tabs, route, embedded callers, private attachments and printing after successful save. Fix failed read feedback (R3). Align candidate selection with per-row input and immediate totals; show voucher, number, date, detail, amount, already allocated, allocated now and due. Verify amount-in-words setting, effective default and manual override against C1419 before changing the existing field. |
| Saved receipt → receivables | Receipt4.PNG, original S080 (rental final settlement) explicitly instructs finding the closed agreement's receipt, selecting the row action, entering Allocated Now and saving. C1220 loads/saves debit/credit line allocations. C1424 checks the cheque and gates closed/reallocation cases. S075 describes the separate advance receipt at agreement opening. | Source shows draft intent, approval and a journal-side settlement owner. Receipt lacks the saved-row action (R5). Closing an agreement and closing a voucher are separate concepts. S080's statement about generating an invoice is specific to that journey; reconcile it with the agreement/invoice owner before claiming parity for automatically generated final receipts. |
| Alternative receivables entry with charges | S086 Rental Extras Settings describes requiring charges against an invoice. C1221:100–110,127–185 reads configured types, places sub-allocations on each receivable, and sends these and agreement allocations to the receivables writer. C1424 selects this editor using a capability. | Model as an optional invoice-level subdivision of a settlement only when enabled and its sum, persistence and agreement rules are frozen. Cover it separately from Receipt5; a separate posting for each subdivision would need independent evidence. |
| Saved receipt → charge types | Receipt5.PNG, C1427:29–76. Header shows receipt amount 1,022.58, with rows such as Rent, Mileage, Fuel and BabySeat. Reader supplies editable rows; writer takes receipt identity and a charge collection. C1416 uses an agreement-specific reader/writer. C1424:226–227,801–832 distinguishes visibility/reallocation rules and bounced-cheque guard. | No equivalent Receipt action or write contract (R6). Start catalog mapping with Sigma ChargeSettings, scoped by module, charge type and rate type, with display order/active state. Verify how to select and deduplicate types for standalone vs agreement receipts. The global ChargeTypes enum includes aliases and non-rental values. Link-account mappings serve a different purpose. |
| Additional source types and DDA | Receipt1 shows Opening Balance, 500 original, 300 already allocated, 200 due. Receipt4 includes a Transportation invoice. Receipt.PNG and C1423 show a settings-driven DDA import with row outcomes. | Verify opening customer debit provenance (R7). Transportation is already an InvoiceBase source when the actual posted matching line qualifies. Keep DDA on a separate import track (R8). |

**Evidence anchors.** [Original S080](../../references/speed-analysis/2026-10-27/library/text/07bacccea6e9417d.txt), [original S086](../../references/speed-analysis/2026-10-27/library/text/d5164dd46b6c297e.txt), [Speed Receipts controller index](../../references/speed-analysis/2026-10-28/sidebar/18-vouchers/screens/04-receipts.md), [settings by screen](../../references/settings/COMMON_SETTINGS_BY_SCREEN.md), [Odoo payments](../../references/odoo-rental/2026-11-02/originals/content/applications/finance/accounting/payments.rst).

## 3. Confirmed correction contracts

| ID | Current failing path and owner | Change and acceptance |
|---|---|---|
| R1 | ReceiptService.Read.cs, ReadReceivablesCoreAsync calls the partner account resolver with allowCreate true for an ordinary load. DefaultContactGroupProvider and contact group autolink can persist setup during GET. | Use lookup-only resolution for every receivable read. Return the existing localized missing-account failure. No group, account or link gets created by opening the page or pressing Retry. Keep setup writes under their existing owner. |
| R2 | The same query probes 501 historical source lines before resolving ownership and removing fully settled debts. The frozen reader requires a complete bounded result and selected-line issues. | Apply the 500-result limit to actual eligible output plus retained issue rows. Prefer server aggregation of effective allocations and filtered, deterministic ID batches for remaining provenance checks. Keep a bounded query per batch; no query per row, silent truncation or uncapped client history load. Preserve the separate allocation-record safeguard or replace it with equivalent bounded aggregation. Protect invoice-origin targetLineId and selected-only write revalidation. Test 501 historical with one open, exactly 500 eligible, 501 truly eligible, and an unavailable saved target. |
| R3 | Receipt details save guard exits on a receivable read error; the routed toolbar omits that condition and Retry lives on the allocation tab. | One effective readiness rule across Save, Save and Print and embedded save, including required in-flight reads. Provide visible cause and Retry from the active workflow, preserve entries, and print once after a successful response. Keep normal invalid-field navigation and distinguish an empty successful lookup from failure. |
| R4 | Receipt list search uses CustomerDeposit.Booking.No; AgreementNo projection and ordering only use Agreement/SalesAgreement. | Preserve existing agreement precedence and use a proven owned booking number as fallback. Reconcile multiple deposit links deterministically against the actual relationship before selecting a value; retain the main search's existing coverage. Compare main search, grid cell/filter/sort, report and Excel for a booking-only receipt, plus agreement-only and mixed-source rows. Keep the existing wire field. |

## 4. Impact and ownership decisions

| Area and current owner | Decision | Consumers and impact |
|---|---|---|
| ReceiptService.Read.cs, ReceiptController.cs, ReceiptListVM, ReceiptReceivableVM | Refactor existing queries; keep GET contracts for R1–R4 | List, draft editor, invoice-origin entry and exports. Maintain access, targeted reads, paging and stable selection. |
| Receipt/components/list and components/details, Receipt/services/receipt.service.ts, models, receipt.routes.ts | Extend existing UI; create separate action dialogs after contract freeze | Reuse grid, financial input, local dialog progress, localized error/Retry, keyboard/focus restoration, RTL and current access cancellation. Preserve route/query restoration and embedded callers. Reference data may use existing bindings; balances and action eligibility need fresh reads. |
| ReceiptService.Allocations.cs, ReceiptApprovalLog, ReceiptAllocationDetail, JournalVoucherAllocation, JournalVoucherService and allocation readers | Keep supported draft/approval and JV settlement owners; extend via a receipt-context adapter if needed | Journal screen, ledger balances, list allocation status, approval/void eligibility and saved receipt details must converge after an action. Do not pass existing draft intents off as new post-approval instructions. |
| ChargeSettingsService, ChargeSettings, Receipt settings, charge/distribution consumers | Extend configured-type reads; create receipt-owned distribution persistence only if required by freeze | Charge settings may replace individual configuration rows. Choose stable type identity and historical display under retired settings. Reconcile reporting plus optional invoice/contract splits before writes. |
| OpeningBalanceCustomerService and OpeningBalanceJournalVoucherHelper | Extend read eligibility only for provable source | Customer writer links its customer row to a journal and emits a party/control-account posting. Its posting constructor omits BranchId and the helper groups by nullable branch. Verify effective branch and unique ownership before surfacing it; do not count balancing equity, supplier or staff lines as customer debits. |
| DDA, document guide and print/export | Keep DDA unsupported until import freeze; extend bilingual receipts-topic.ts with each delivered slice | Receipt-only import and outcomes when authorized. Guide must explain draft vs ledger settlement, action eligibility, charge modes and examples in Arabic and English. |

**Replace/Remove.** Replace the premature limit with a final eligible-result check. Remove duplicated readiness conditions after callers are traced. No entities, historical settlements or shared wrappers are scheduled for removal.

**Overrides and forwarding methods.** Compare ReceiptService.GetManyWithNavigationsAsync → GetManyAsync with the inherited Service.cs:918–954. The base navigation method follows a distinct entity materialization path. Keep the override to use Receipt's filters/projection for navigation callers; trace inherited controller entry points in slice A. Keep the Receipt filters/sort/materializer and compare their duplicated booking expressions when fixing R4. For new action code use the existing service/ledger owner and avoid pass-throughs that add no scope, validation or transport translation.

## 5. Target contract and decision register

| Concern | Target or exact remaining condition | Status and authority |
|---|---|---|
| Document, money and states | Draft Save records intent. Approval posts the journal and effective allocations atomically. Active allocations guard Unapprove/Void. Retain currency scale and exact monetary serialization, pending-only foreign-currency policy, special-source locks, tenant/branch and fiscal guards. AllocationState and approval are distinct. | Confirmed, Receipt and currency freezes. |
| Saved receivables | Show receipt available credit, rows and total entered. For an additive action, remaining = authoritative unused receipt credit before this action minus the new total. Per target: proposed amount cannot exceed its available debit. Re-read both sides under the existing write lock, save atomically, refresh list/detail. Cancel writes nothing. Failure retains entries for deliberate review; replay/concurrency must not double-settle. | UI confirmed. Recommended first release uses remaining credit on an eligible posted receipt. Whether closed allocations may be replaced, and how reversal/audit works, needs a separate decision. Do not infer replacement semantics from the Speed payload IDs. |
| Charge types | Show receipt amount and editable amounts per configured type. Validate distinct eligible identifiers and representable money on the server. For the standalone dialog the Speed preview is receipt amount minus distribution total. Determine the persisted owner, partial/full rule, consumed capacity, report destination and behavior on later edit/void before enabling Save. | UI and separate read/write confirmed. S086/C1221 confirm an invoice-level mode. No evidence that the independent C1427 command posts ledger entries, or that the two modes share a single balance. |
| Access and operational settings | Receipt-specific backend determines action availability and rechecks on read and save. Map actual grants, reallocation capability, cheque status, agreement-only/partial and on-screen switches; separate draft/posted/voided/rejected, blocked source and access-lost cases. Use current branch/session. | Speed visibility guards confirmed. Numeric subtype/status codes and Speed feature keys cannot be carried over as Sigma permissions. Freeze with access and finance owners where current handlers do not prove equivalence. |
| Readers, writers and reports | Draft GET and Add/Update retain their existing envelopes. Two independently addressable saved-receipt operations require typed queries and commands, eligible targets/type identities, amount precision, conflict/error and read-back. Receivables use the actual target ledger line; standalone charges carry the configured type and amount. Do not expose the generic child mutation endpoint. Verify who reads each total in list/detail/report before freezing a new DTO or schema. | Existing API confirmed. Exact new route names, eligibility flags and audit model belong to Phase 1 after the policy is known. |
| Opening balances | Include only if a posted customer opening debit is attributable to the effective party, branch, account and currency and supports exact paired settlement. Preserve type label Opening Balance. Verify branchless and ambiguous examples; reject unprovable targets with a reason. | Producer confirmed; branch attribution and settlement/rebuild interaction unresolved. Opening-balance owner must prove it or agree a separate correction. |
| DDA import | Obtain a de-identified sample and field profile; freeze file/encoding, row identity, duplicates across retries, partial failures, payment/branch scope, approval/settlement and audit. Validate dry-run vs apply and row-level outcomes. | Wizard and configured fields confirmed, Sigma import policy missing. Separate owner: payments/import. |

**Option and decision review.** For posted receivables, adding only unused credit preserves the existing entries and uses the current settlement engine. Replacing prior allocations also changes target balances, audit and reversal responsibilities. Speed gates reallocation separately. For charges, a receipt-only breakdown has different consumers and rollback from invoice-linked sub-allocations or a posting. The known reader/writer separation supports distinct contracts; it does not decide which balance changes. For the picker, retain the complete bounded API first; a paged, searchable contract for more than 500 genuinely eligible rows is a separate extension requiring all editor consumers to adopt it. For the charge catalog, project eligible configured types rather than duplicating an enum in Angular. Unique type scope across modules remains a contract decision.

**Open decisions and resolution.** First reconcile recorded Speed variants and existing Sigma authorities. Finance and access owners are needed only for unresolved financial or grant changes: posted add vs replace, eligible states/source kinds including automated closing receipts, and cheque/period/reversal gates; standalone charge effects, allowed coexistence with invoice-level splits, and agreement-mode capacity; branch proof for opening balances; DDA matching/replay. Obtain a representative before/after receipt, linked invoice, charge report and journal for the same allocation if available. Keep each dependent writer gated independently. UI-only evidence never grants a posting or a new permission.

## 6. Data readiness, retention, migration and rollback

| Scope | Current evidence and proposed check on verified Sigma development data | Retention, correction and rollback |
|---|---|---|
| Receipt/party/list | Unverified in live data. Compare eligible party with and without posting setup; ordinary vs invoice-origin reads; one booking receipt, one agreement receipt, and a receipt with multiple linked deposits. Record counts before/after GET. | Keep records. Missing setup is reported and corrected by its existing settings owner. R1–R4 plus date/UI fixes require no schema migration or backfill. Roll back code as a unit if list/edit contracts regress. |
| Receivable/journal balances | Check one posted partial receipt, two simultaneous claims for the same balance, an exhausted line, invalid historical selection, a bounced cheque and foreign/other-branch sources. Compare effective allocations on both sides before and after. | Retain valid historical pairs and original receipt amounts. Never infer a target from voucher text, fabricate a credit, or automatically unlink allocations. A failed command rolls back atomically. Disable a new writer first; undo accepted financial changes only through an audited, approved operation. |
| Opening balances and charges | Check a posted customer opening debit with a verifiable branch, a branchless one, and one shared header. For charges compare active/retired and repeated module/rate settings and a saved breakdown against source statements. | No inferred branch, grant, charge split or backfill. If a new charge breakdown is confirmed, propose a scoped EF migration (candidate AddReceiptChargeAllocations) with stable keys, uniqueness, owner/amount precision and delete behavior. Verify the target database, test migration on dev, then release API before enabling the UI. No migration is assumed for R5/R7 until the owner mapping is proved. |
| Import | Unverified. Accepted, duplicate, rejected and replayed sample rows must be identifiable by the frozen importer. | Do not import guessed rows. If new storage is necessary, plan its own migration and recovery after freeze. For persisted histories, prefer stopping new writes and retaining audit over dropping data. No old experimental row compatibility paths. |

## 7. Dependency-ordered slices and acceptance

| Slice | Dependency and work | Definition of done |
|---|---|---|
| A. Correct the existing list and editor (R1–R4) | Ready. Phases 00–03, 05–06. Start with regression cases for read-only lookup, actual eligible count, Save/Retry and booking-only projection. Extend in place. Keep the owner-approved current month and preserved URL dates. Verify the party picker, language and common auto-calculate setting with actual readers. | No writes on GET, eligible boundary tests pass, saved filters survive return, both Save actions communicate the same reason, booking is visible in all outputs. Auto-calculate on new amount follows the common flag. The field remains editable. |
| B. Open customer balances and per-line allocation entry (R7 and draft picker) | After A, establish branch/source proof before opening-balance inclusion. Phases 01–03, 05–06. Reuse exact ledger-target reads and selector where appropriate, support entering amounts across visible candidates and preserve existing drafts/embedded context. | Opening balance example 500 − 300 = 200, enter 50 → row residual 150. A Transportation invoice with qualifying ledger line appears once. No equity or ambiguous opening rows, negative capacity, lost selections or double counting. Draft Save leaves effective ledger unchanged. |
| C. Saved-receipt receivables (R5) | After A and posted-action/permission freeze. Independent of R7 rollout. Phases 01–06. Extend existing ledger owner and connect row action, totals, audit, permission checks and authoritative refresh. Optional invoice charge subdivisions depend on their own S086 contract. | Receipt with 100 unused opens with 0 entered and 100 remaining. Allocate 60, reopen: remaining credit 40 and target reduced by 60 once. Cancel, retry after conflict, stale tab, concurrent second writer, allocation guards, journal and list status checked. |
| D. Saved-receipt charge types (R6) | After catalog/effects/permissions freeze. Can proceed independently of C if no ledger capacity is shared. Phases 01–06, schema only if necessary. Implement and qualify standard or agreement variant according to actual settings. | For 1,022.58, enter Rent 700 and Fuel 322.58, show total 1,022.58, remaining 0, save/reopen exact amounts. Reject disallowed excess, stale/duplicate types and unauthorized access. Compare invoice due and journal before/after to the frozen effect. Test both allocations on the same receipt and confirm no double counting. |
| E. DDA (R8) | Independent after import freeze. Phases 01–06. Implement preview/validation, guarded apply, per-row outcomes and replay handling. | Same approved file twice creates the expected single receipt per accepted row; invalid rows are traceable and produce no unintended receipt or settlement. |
| F. Reconciliation and guide | With every delivered slice, reconcile current source and both UI languages with screenshots, contracts and settings; close only delivered variants. | Test applicable routed/embedded, print/export, permissions, no-data/loading/error and keyboard/RTL cases. Keep blocked capabilities explicitly marked with their remaining evidence. |

## 8. Verification and handoff

During implementation, run the affected API/Angular builds, filtered backend receipt/branch/allocation cases and Receipt list, details and details.context-reads specs; lint the changed Angular files. Include relational checks for eligibility, 500/501 boundaries, query count/duration and transaction isolation. Compare page reads for list/view, create/edit context loading and guarded draft delete; propose an index only after a query plan demonstrates the need. Preserve in-progress invoice-origin changes. Scoped reviews must reconcile API producer/consumer, action state, totals and both language versions of the guide.

Owner runtime acceptance covers selecting a party, recovering from a failed read, saving/printing a draft, approving, allocating a remaining balance, reopening both allocation dialogs with the applicable grants, and comparing authoritative ledger, report and export results. Exercise at least two branches and two users contending for one receivable. New writers remain off until their blocked contract and rollback checks are satisfied.

Planning evidence only: inspected the referenced source, original Speed explanations, captured client, pinned comparison and current contracts. All eight recipe drift checks passed. No application, database, migration, browser, build, tests or lint ran in planning. Suggested documentation commit: `docs(receipts): plan Speed receipt and allocation parity`.

### Slice A implementation conformance

| Concern | Authority and reference | Source match |
|---|---|---|
| List, filters and output | UI5, UI6, UI17 and BE9. Receipt List uses the existing DataTable and FilterPanel, with output ownership shared by Excel and report. | One booking fallback supplies the projected agreement field and sorting. The main search retains all valid linked matches. Oldest eligible deposit ID is the stable tie-breaker. The party selector filters by name and code. |
| Routed and embedded editor | UI13 and UI22. The Workshop Job editor is the UI08 routed-shell reference. Receipt keeps the shared StateMessage and primary action controls. | Save, Save and Print and embedded Save bind the same readiness rule as the handler. The editor shows a single receipt allocation failure and Retry above its tabs. Amount in words uses the common flag and the existing exact amount formatter. |
| Ledger reads | UI14 and BE15. InvoiceService is the financial backend reference. Receipt uses ledger-effective allocations and the journal source resolver. | The account lookup is read-only. The reader visits fixed-size ID batches and returns at most 500 eligible or saved issue rows in the existing order. Server aggregation preserves both line directions and legacy header attribution. No schema or permission changes. |

The new source query is used by the existing receipt list, column filters and
all-pages report and Excel reads. Displayed columns and the DTO fields still
match the existing grid contract. Allocation money remains an exact decimal at
the original precision. AutoMapper, journal writes and approval rules are
outside this slice. No migration is required. Keep the existing approval,
list and lookup owners. Query timing on the target SQL Server, visual checks,
and live saved receipt and export verification remain owner acceptance items.

Executed verification for slice A

| Check | Result |
|---|---|
| `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore` | Passed with 0 warnings and 0 errors in the final build. |
| `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter "FullyQualifiedName~LeaseWave1AuditTests.Receipt_\|FullyQualifiedName~BookingReceiptScopeTests"` | 10 passed. The original account and 501-source failures reproduced before the fix. The tests use an isolated in-memory database. |
| `npx ng build sigma --configuration development` | Passed after the final Angular edits. |
| `npx ng test --watch=false --browsers=ChromeHeadless` with the Receipt-only test include and temporary test tsconfig | 40 passed. The new Details retry case failed before the UI fix. |
| `npx eslint` on the five changed Angular files | Passed. |
| Recipe drift and scoped source diff checks | Eight recipe entries passed. No whitespace errors. |

Suggested commits

- Backend — `fix(receipts): bound open receivable reads and show booking numbers`
- Frontend — `fix(receipts): show allocation retry and apply receipt editor settings`
- Documentation — `docs(receipts): reconcile the first Speed parity slice`

### Slice B draft allocation

The routed and embedded receipt editors show each eligible receivable in the
existing editable collection table. Their exact-money controls start at zero
for unselected sources. The editor retains positive or unfinished input by
ledger line ID on reload, revalidates it against the refreshed balance, and
keeps entered amounts visible when a target disappears. A blank or zero amount
is omitted by the existing draft payload builder. The invoice-origin flow
continues to read and seed its exact target. The draft never reserves or
settles ledger capacity.

UI14 uses the Credit Note receivable editor for direct entry, reload, numeric
focus and per-row error presentation. The receipt uses its existing automatic
source read, bounded table, responsive toolbar and shared summary. Existing
receipt and receivables grants apply to reload and editing. The API, mapper,
ledger and schema for the draft grid already support this contract. The
bilingual receipt guide now covers entry, reload and correcting a stale amount.

The customer opening balance source remains a separate pending part of slice B.
OpeningBalanceCustomer has a journal header link and no BranchId or ledger
detail identity. OpeningBalanceCustomerService creates its posting instructions
without a branch. OpeningBalanceJournalVoucherHelper groups by nullable branch
and blocks rebuilding a journal with active allocations. JournalVoucherService
also excludes OpeningBalanceJV from its generic allocation action. Resolve the
branch attribution and exact target ownership with the opening-balance and
finance owners, then qualify settlement and rebuild together. The screen
continues to show only proven eligible sources.

The standalone saved-receipt action remains gated by its receipt-side access
and financial contract. JournalVoucherService.AllocateAsync starts with one
target journal line and several sources. The Speed action starts with one
receipt and several targets. A receipt-side command needs a defined atomic
write, allowed receipt/cheque states and a decision about replacing prior
settlements. Running one existing command per line would allow a partial write.
The standalone charge-type action and DDA entry retain their Phase 1 gates.

Verification on 2026-12-04. The development Angular build passed. The three
Receipt specs passed with 41 tests using the Receipt-only test configuration.
The new regression initially reproduced the empty draft table. It now covers
two initially unallocated rows, a 500 original / 300 previously allocated /
200 due scenario, a retained 50 allocation, a later 40 cap, and clearing a
target that becomes unavailable. ESLint passed on the five affected template
and TypeScript files. The scoped source diff check passed. Live application,
layout, SQL and the blocked settlement journeys remain pending. No backend
project was changed in this slice.

Suggested commits

- Frontend — `feat(receipts): enter draft allocations on eligible receivable rows`
- Documentation — `docs(receipts): reconcile draft allocation and opening balance eligibility`
