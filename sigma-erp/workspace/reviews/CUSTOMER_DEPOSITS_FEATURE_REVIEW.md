# Customer Deposits — implementation and reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-10-26 |
| Contract | [Frozen screen handoff](CUSTOMER_DEPOSITS_SCREEN_CONTRACT_FREEZE.md) |

## Manifest and scope

Owner request: «راجع شاشة Deposts وانشي المتبقى», with Deposit1.png, extend.png and Transfer.png. Tier M, one financial-source register with two action dialogs. The screenshot is functional/content evidence, not a visual implementation template. The frozen handoff records each explicit item, the exact grid/DTO pairing, filters, actions, route and exclusions. Canonical sources: Master1–5/7; UI catalog01 list composition and09 action dialog; UI1/2/3/4/5/6/7/8/13/16/17/19/20/21/22/23/24/25/26/27/28/29; BE2/3/4/5/6/7/8/9/10/15. Recipe -Check initially passed all eight packets, with no refresh needed. Applicable packets00/01/02/04/05/06; Phase3 generic CRUD and unrelated financial transitions are excluded.

Initial source paths: vouchers sidebar Deposits → CashDeposit → banking CashDeposit list, which is a different business. CustomerDepositController/ICustomerDepositService/CustomerDepositService, CustomerDepositProfiler and CustomerDeposit DTOs already exist. A separate customer-deposit Angular list was absent. Selected frontend reference: Workshop/Job list and close-job, with actual FilterPanel/DataTable/EditorDialog/ReportPage contracts inspected. Existing server wrapper is an explicit financial-source exception to generic entity CRUD; Receipt/PDC/opening balances retain their ownership. The journal decision sheet's F2 preserves Customer Deposits Payable; this task does not change posting accounts or posting timing.

Both repositories were clean at initial discovery. Concurrent unrelated Receipt edits appeared while the task ran, after the baseline; they belong to external/user work and are preserved. All final Git checks and diff review must use the explicit customer-deposit/wiring/guide/vocabulary paths, not attribute those Receipt changes to this task.

## Decisions and action inventory

| Decision | Evidence / disposition |
|---|---|
| New screen route | `/CustomerDeposit`; retain `/CashDeposit` for banking. Change only the vouchers Deposits link. Root authentication and HttpClient interceptors remain the existing owners. |
| List / modal shape | Canonical Job list shell plus typed action dialogs; no source-record CRUD editor, approval, arbitrary delete or permission API. |
| Transfer semantics | The existing service moves the source agreement link; it does not split money. Keep whole amount read-only, require equal authoritative source amount and a different agreement belonging to the same customer. Partial transfer needs a separate financial design, not an editable amount that the server ignores. |
| Extend semantics | New days replace the total hold days, not add to them. Preserve existing server state contract and unique-write boundary; no new posting or refund. |
| Read-only maturity | Due To Return means nonvoid held/expired positive balances whose source date plus hold days is on/before the server day. It does not declare a financial refund or change stored state. |
| Money / mapping | Source amount and total consumed remain server-owned. Live usage sum gives used portion; refund residual is total consumed minus usage. No new persisted totals, rounding or tax policy. Historical inconsistencies require owner investigation, not backfill. |
| Reporting | Snapshot the applied filters; fetch every page through shared fetchAllPages, then preview/export. Used report narrows to actual positive usage. Report totals/count/print must not represent one server page as complete. |
| Source creation / edit | Existing Receipt, PDC and opening-balance source workflows remain owners. No Add/Edit/Delete is inferred from these captured states. |
| Other server actions | Use, Refund, voucher details and outstanding invoices exist but are not shown in the captured menu or dialogs; no additional financial form is invented. Their current API remains compatible. |
| Reference actions | Job close/labour/gate/quality/cancel have no customer-deposit workflow; Not Applicable. Extend and Transfer are Supported by the screenshots and target endpoints. |
| Schema | No entity/configuration/migration/snapshot changes in this task; no Add-Migration required. |
| Shared extraction | Existing shared page/filter/table/dialog/feedback/lookup/print/export owners cover the required repetition. Remaining logic is specific to deposit source/maturity/transfer; no competing wrapper or reusable new owner is warranted. No new general book/skill rule. |

## Performance and indexes

Before: no customer-deposit route existed; the vouchers link ran an unrelated banking workflow. Server Search used count + projected page without real TotalCount or paging clamps; source date/customer/agreement branches did not consistently cover opening/PDC sources. Transfer ignored its amount. No elapsed-time baseline was run.

After: list Search remains two sequential source materializations (filtered Count and bounded projected page); no per-row requests, Includes, full entity materialization or parallel EF operations. Usage totals join by tenant-owned live usage and deposit identity; the count shares the same filter/used-only scope. The usage aggregate can still scan a large tenant's usage population depending on SQL optimization; plan/IO verification is pending. The page contains at most100 rows, default15. Enum type names are converted after materialization. Search returns authoritative clamped page and exact count; the consumer adopts those values and updates the same-path route without a duplicate request.

Types performs three distinct scalar source reads sequentially on its DbContext (receipt labels, PDC enum, opening enum), then merges small labels; it runs in parallel with the initial list and Customer bootstrap at the HTTP level. It is not a critical-path prerequisite for showing rows. ActionContext is one projected identity read with correlated usage existence; TransferAgreements is one eligibility/source projection plus one same-customer agreement projection, rather than reloading action context and customer in separate queries. The transfer dialog reads context/candidates concurrently over separate HTTP scopes. Candidate lists are complete for that customer; very large agreement histories remain a payload measurement consideration. Extend has a tracked lookup and save inside its existing unique-write boundary; Transfer adds authoritative source/context/history/target validation before its one source-link save. These are one-record operations, with no collection write loop. The existing generic GET now inherits the controller route and calls the feature's projected GetManyAsync instead of the recursive navigation loader; its count and page size are corrected too. No speed claim follows from fewer source calls or a visible loader.

Complete reports/Excel request sequential100-row pages through fetchAllPages, aborting the whole output on any failed page. Rendering is local15-row paging; print preparation disables scroll/pagination so the complete loaded result flows to paper. Reports can legitimately consume more time/memory than one list page. There is no new bulk export endpoint or financial cache.

| Query / table | Existing source-declared coverage | Candidate / disposition | Benefit hypothesis and cost |
|---|---|---|---|
| Tenant CustomerDeposit list ordered Id descending | Snapshot and CustomerDepositConfig: PK Id, source FK indexes, `(SubscriptionId, BookingId)`, unique `(SubscriptionId, OpeningBalanceDepositId)` filtered to live nonnull opening source | Proposal only: `(SubscriptionId, Id DESC)` INCLUDE `(IsDeleted, Status, ReceiptId, PDCReceivableId, OpeningBalanceDepositId, ExpiryDays, UsedAmount)`; no filter. Compare usable tenant prefix of BookingId index and clustered Id plans before adding. | May avoid tenant scan/sort for paged register. Wide includes increase storage and write maintenance; may be unnecessary at small tenant volume. No support for substring number seeks is claimed. |
| Usage sum / transfer history by tenant and deposit | CustomerDepositUsageConfig and snapshot: single CustomerDepositId FK plus Branch/PaymentMethod/Receipt FK indexes | Proposal only: `(SubscriptionId, CustomerDepositId, IsDeleted)` INCLUDE `(UsedAmount)`; no filter, preserving nullable live semantics. Compare existing FK lookups and actual plans first. | Could cover bounded-page usage/history enrichment. Adds write/storage cost on every usage; not justified without owner IO/cardinality measurements. |

Repository.Query uses `IsDeleted != true`, and IsDeleted is nullable. A `[IsDeleted] = 0` performance filter cannot silently exclude historical null rows. Existing opening-source uniqueness is retained. No index has been added/applied; deployed schema/statistics/SQL plans are unknown. Source snapshot read was inspection only.

Owner timing plan: use the same frontend/API/database versions, tenant, device/network, date/type/customer filters and15/100-row page sizes; record tenant deposit/usage counts and source distribution. Collect at least five comparable runs each with cold and warm Customer reference cache. Measure first usable page separately from settled auxiliary options, then Search, paging, action context/agreements, save and a complete multi-page report/export. Capture HTTP counts/payload sizes, SQL commands/IO/actual plans and render time where available; unavailable breakdowns remain unknown. Compare equal row identities/counts/totals and action guards, empty/last pages and failed/cancelled requests. No owner-agreed millisecond target exists; establish the baseline before setting one. Timing, SQL translation and index acceptance remain pending owner verification.

## Final reconciliation

| Concern | Actual final producer → consumer | Source result / pending acceptance |
|---|---|---|
| Active route | Vouchers sidebar Deposits → `/CustomerDeposit` lazy import → CustomerDeposit_Routes → CustomerDepositsComponent; child showPageLoading=true | Corrected. Banking `/CashDeposit` and its menu remain independent. |
| Page width / scroll | Component host sigma-route-host → sigma-list-page → sigma-list-panel → sigma-list-table → DataTable fill | Matched source: styles.scss host display:block,height100%,min-width/min-height0; page/panel flex column, shrinkable, overflow hidden; one table scroll owner. No feature stylesheet or host geometry overrides. Same shell in empty/loading/error/populated states. |
| Responsive / theme | FilterPanel stableLayout; shared six-column main row, three-column/narrow one-column rules; shared tokens/controls/dialog breakpoints | No feature color/spacing/breakpoint fork. Desktop/sidebar-open/closed, intermediate widths around1200/1250/720/992 and mobile, RTL/light/dark and short-height visual measurements remain pending. |
| Grid/DTO | depositNo, paymentMethod, date, expiryDays, customer, customerCode, agreementNo, status, amount, usedAmount, refundedAmount, availableAmount ↔ DepositNo, PaymentMethod, Date, ExpiryDays, Customer, CustomerCode, AgreementNo, Status, Amount, UsedAmount, RefundedAmount, AvailableAmount | Exact displayed fields plus identity and IsVoided/CanExtend/CanTransfer. Used callback formats UsedAmount−RefundedAmount through shared formatMoney. Source amount/consumed/refund/available authority stays backend. Existing ListBaseVm plumbing is retained under BE3/BE19; unused declared CustomerId/source IDs removed. |
| Filters | CustomerDepositsComponent.filters/applied → toListParams with pageNo adapted to PageNumber → SearchDepositsAsync FilterHelper | depositNo/agreementNo substring; numeric customer/status; exact type label; inclusive date days; maturity/used flags. Empty values omitted, status0/false retained. Reset=current month. Deliberate all-dates marker survives route restoration. Screen has no remote sort or advanced column-menu promise. |
| Count / page / export | Search CountAsync + Id-desc Skip/Take + TotalCount/TotalPages/PageNo/PageSize → list signals; getAllList → fetchAllPages | Matched; clamp10–100, default15; returned clamp adopted without a second HTTP read. Complete applied-filter report/Excel; retry retains original snapshot. |
| Extend | CanExtend + ActionContext → typed newExpiryDays → POST Extend/id → ExtendDepositCoreAsync | Existing rule retained: not voided/refunded; positive Int32 days replace duration; Expired returns to InHold. No monetary effect. Source transition retained even where a later policy review may choose stricter maturity semantics. |
| Transfer | CanTransfer → ActionContext and TransferAgreements → typed toAgreementId + read-only amount → POST Transfer/id | Held, nonvoid, total consumed exactly0, no live usage row (including a zero-valued historical row), exactly one live same-tenant Receipt/PDC with customer and positive amount. Opening source excluded. Writer rechecks context/history, full current amount, another live same-customer agreement. No new journal. |
| Save / exit | Action component disable/forms/saving + route canDeactivate + shared confirmation | Both failure channels retain input and enable Retry Save. Dirty close/Escape/departure uses shared discard; pending save blocks close/departure. Parent success closes and reruns applied query. Lasting row trigger and report opener restore through shared focus helpers. |
| Feedback | Every new request sends X-Skip-Error-Interceptor; apiErrorMessage/composedReadErrorMessage; no feature success toast | One inline failure owner and existing global successful-mutation interceptor. New backend business keys have EN/AR resources. |
| API and namespaces | ICustomerDepositService, controller, CustomerDepositActionContextVM, service/profiler and TS service/model | Exact route/verb/envelope/payload/nullability checked. DropdownDto has id/value/no. Controller namespace/imports use verified ServerAPI GlobalUsing; business enum/model/EF imports use Business GlobalUsing; ViewModels own namespace is explicitly imported by interface/service/controller. SDK project source inclusion and Business→ViewModels/Helpers references inspected. No compiler claim. |
| Mapping / overrides | CustomerDepositProfiler explicit read mappings; generic GET override removed | Existing read map updated for PDC agreement, refund/available values and action state. No ReverseMap/new write map. Existing service overrides Add/AddList/Update/UpdateList/Remove preserve unique-write/domain/history guards; GetMany remains justified by source joins and projected scope. No delegating controller GET override remains. |
| Financial / schema | Existing Receipt/PDC/opening writers and ExecuteUniqueWriteAsync<JournalVoucherAllocation> | No entity, EF config, snapshot or migration change. Existing Use/Refund posting and allocations untouched. No Add-Migration required for this task. |
| Shared extraction / learning | Shared FilterPanel/DataTable/EditorDialog/StateMessage/ReferenceLookupBindings/ReportPrintService/export/focus reused | No new repeated generic behavior required extraction. Feature-only source/transfer/read rules stay local. No new reusable book/skill rule or packet regeneration needed; recipe -Check passed again at handoff. |

### Cache source evidence

All URLs are exact relative URLs under environment.baseUrl; no extra `/api` prefix is assumed.

| URL / envelope / consumer | Classification and source/writer evidence | Bootstrap / watch / state / teardown | Final status |
|---|---|---|---|
| Customer/GetSelect — Results<DropDownSelect>, list loadCustomers | Approved reference: CustomerService.cacheSelect=true → BaseService/ReferenceLookupCacheService. CompanyPartnerService and IndividualPartnerService declare Customer dependency and invalidate on successful typed/inherited writes; server lookup-customers topic registers Company/IndividualPartner and RealtimeCommitTracker publishes after commit. | Finite successful getSelectList precedes once-bound ReferenceLookupBindings key customers. Getters retain edited/applied selected IDs and current labels. Context reset applies empty options rather than remerging old labels; no control defaults/draft resets. Both bootstrap failures expose Retry, watch failures retain values and expose shared Retry; takeUntilDestroyed tears down. | Matched source; TTL/reconnect/context/network acceptance pending. Import persistence is covered by the same source-owned postcommit topic; no new import UI or local import adapter added. |
| CustomerDeposit/Types — Results<string>, loadTypes | Direct operational source labels from deposits and their current Receipt/PDC/opening sources; CustomerDepositService does not opt into reference cache. | Finite read; inline Retry, retained selected label, no watch/replay/storage. | Valid direct-read exception; timing pending. |
| CustomerDeposit/Search — Results<CustomerDepositListVM>, request/readAll | Direct operational financial register, page/action/balance facts require current reads. | switchMap cancels earlier list request; takeUntilDestroyed; report/export finite complete snapshot and Retry. No reference cache eligibility. | Matched source; SQL/runtime pending. |
| CustomerDeposit/ActionContext/id — Result<CustomerDepositActionContextVM>, action.load | Direct current source/action eligibility/amount. | Finite dialog read; Retry replaces context only after success. Destroy cancels; no cached action flags. | Matched source; concurrent-state journeys pending. |
| CustomerDeposit/TransferAgreements/id — Results<DropdownDto>, action.load | Direct operational candidates for current deposit/customer, not ordinary reference labels. | Finite read, context/candidate success required together, retry and teardown; draft not rewritten by background cache emissions. | Valid direct-read exception; large-history payload timing pending. |
| Status choices / maturity flags | Local constants and existing DepositStatus values; no HTTP/source writer/watch. | Translated from local keys without enum renaming. | Matched. |

The source cache remains shared; no new cache, socket, financial-number-policy read or source eligibility expansion. Existing positive persisted-row import invalidation policy is not replaced by a feature watcher; source commit topics and TTL remain the shared delivery boundary.

### Loading and request visibility evidence

| Operation | Start/finalize/cancel and visible owner | Busy/error/recovery and final source evidence |
|---|---|---|
| Initial/Search/paging/refresh | requests.switchMap(defer) sets loadingList and calls LoadingService.startLoading; inner finalize calls endLoading on success/false/error/cancel; takeUntilDestroyed handles departure. Page-global owner. | DataTable showLoadingIndicator=false; Search button uses shared suppression; route showPageLoading=true → LayoutComponent.showPageLoading → layout template sigma-shell__loading / shared StateMessage. Error/Retry and table busy remain. |
| Report/Used Report/Excel data load | readAll defer starts global count and exporting; finalize releases; destroy cancels. Overlay opens only after complete data response, so the fetch uses the visible page host. | One global loader, applied snapshot preserved, complete-result failure exposed with Retry. Preview print is a local render session, with no redundant fetch/loader. |
| Customer/Types auxiliaries | Local selector loading flags, finite finalize; retained cached revalidation silent; shared ReferenceLookupStatus handles missing-data watch state and Retry. | No global progress starts; retain option selection/draft. Root header cache-refresh badge remains shared. |
| ActionContext/candidate dialog reads | action.load defer sets local loadingData; forkJoin completion/error/destroy finalize releases. Body-appended EditorDialog uses one local StateMessage because overlay hides page host. | Forms/close disabled while reading; no table/global read loader; inline error Retry. |
| Extend/Transfer writes | action.save defer sets saving, disables forms and starts global count; finalize releases on every terminal path. Route guard and navigationActivityInterceptor retain independent write protection. | Shared EditorDialog saving flag/disabled footer, inline error/Retry Save. Global page owner retained under UI22. Actual global write-loader visibility relative to the body-appended overlay needs owner visual acceptance; no competing feature host introduced. |
| Same-path navigation | LoadingService compares parsed UrlTree path only; navigationActivityInterceptor preserves same-path read lifetime. writeListRoute query updates retain pending counts. | Real path departure resets page progress; read destroy/cancel still finalizes; independent write safety is retained. Source wiring verified; overlap/timing acceptance pending. |

### Guide handoff

Content: `SiGmaAngularFrontEnd/src/app/modules/UserGuide/content/customer-deposits-topic.ts`, registered as CUSTOMER_DEPOSITS_TOPIC in invoice-guide.ts. Existing reader route `/UserGuide/vouchers-cash` includes `/CustomerDeposit` in its group routes; existing sidebar groupGuide entry remains the only module-guide entry. Coverage: purpose and source prerequisites, customer deposits versus bank deposits, current-month/all-dates/search/reset, statuses/maturity, separate use/refund/balance, whole-source transfer limits, hold-day replacement, complete reports/Excel/print, failures/Retry and dirty close. English/Arabic content and final action/route rules reconciled; guide navigation/RTL/theme/print acceptance pending.

### Source checks and owner verification

Root reviewed the complete customer-deposit scoped diffs separately in SigmaBackend and SiGmaAngularFrontEnd, including new files, route/menu/vocab/guide/tsconfig changes. Shared vocabulary/resource files also contain concurrent Receipt work: only the CustomerDeposit additions belong to this task; unrelated edits were preserved. No merge markers or scoped whitespace findings. Final source syntax inspection parsed10 scoped TS/HTML files: zero TypeScript/Angular-template syntax errors, zero unresolved local imports, all runtime TS entries present. English/Arabic feature vocabularies each contain51 matching keys with no missing literal consumers; backend CustomerDeposit message family contains50 keys with Arabic coverage and no duplicate deposit keys. XML resource parsing passed. Installed shared/PrimeNG declarations inspected; parser checks do not establish Angular template type-checking, C# compilation, EF translation or runtime behavior.

Owner checks:

1. Build both repositories, then open Vouchers → Receipts and Payments → Deposits and confirm the banking entry still opens bank deposits. Review current concurrent Receipt work independently.
2. Check receipt/PDC/opening rows, same customer/code/type/amount/date/agreement across Search and source; inclusive last-day times, null/legacy dates, all statuses, status0, empty filters and all-dates reload. Check15/100 rows, exact last-page count and a saved page beyond the new last page.
3. Check empty/false/HTTP failure/Retry and rapid paging cancellation, query-only route updates, loader overlap and action overlay read/write visibility. Confirm close/departure and double-save are blocked during writes, while errors preserve the draft.
4. Extend an eligible deposit, verify total-day replacement and existing Expired→InHold transition. Verify a refunded/voided deposit is rejected by the endpoint even if an old menu was visible.
5. Transfer an unused held Receipt/PDC deposit to another agreement for the same customer; verify source link and list refresh. Submit different amount, same agreement, foreign-tenant/customer target, opening source and usage/refund history; each must be rejected without a journal/balance change.
6. Reconcile Used/Refunded/Balance with actual source/history, including imported legacy records and partial use+refund. No historic data was repaired. Compare multi-page report/Used Report/Excel row identities and applied filters; force a later-page failure, retry, switch language and print/cancel/reopen.
7. Run the reproducible performance/SQL/index plan above and accept the layout/keyboard/RTL/theme/guide at desktop/intermediate/mobile and short heights. No runtime pass is claimed here.

No blocking Missing/Conflicting requirement remains within the screenshot-proven screen scope. Partial transfer and additional Use/Refund/Journal/CRUD workflows remain outside this handoff. Runtime/build/SQL acceptance is pending rather than passed; source review does not imply measured loading speed. Indexes are proposals only, with no schema migration needed for implemented changes.

### Changed files and execution

Frontend root: `F:/My Work/Sigma/SiGmaAngularFrontEnd`. New files: CustomerDeposit/customerdeposit.routes.ts; models/list.ts and action.ts; services/customerdeposit.service.ts; components/list/list.component.ts/html and components/action/action.component.ts/html; i18n/vocabs/customer-deposits.ts; UserGuide/content/customer-deposits-topic.ts (module paths under src/app/modules). Updated pages/routing.ts, layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts, i18n/vocabs/en.ts and ar.ts, UserGuide/content/invoice-guide.ts and tsconfig.app.json.

Backend root: `F:/My Work/Sigma/SigmaBackend`. Updated Business IServices/ICustomerDepositService.cs, Services/BanksServices/CustomerDepositService.cs and MapperConfig/CustomerDepositProfiler.cs; ServerAPI Controller/CustomerDepositController.cs; ViewModels CustomerDepositListVM.cs and TransferDepositVM.cs. Added CustomerDepositActionContextVM.cs in the same ViewModels folder. Added CustomerDeposit keys to Helpers Localization/Shared/GeneralMessage.resx and GeneralMessage.ar-SA.resx. Review artifacts: this review, the screen contract and reviews/INDEX.md.

Phases0/1/2/4/5/6 applied; Phase3 generic record editing excluded because sources remain owned by existing workflows. Two bounded agents used after freeze: sol_worker_backend on gpt-5.6-sol for backend source projection/contracts and terra_worker_ui on the inherited model for the isolated new Angular feature. Ownership did not overlap. Parallelism shortened independent layer work; backend agent stopped at its usage limit, so root finished its missing helpers/writer validation/resources and audited both layers. Root also finished paging/Retry reconciliation after the UI agent handoff. Integration/reconciliation remain root-owned; no agent declared overall completion.

Suggested frontend commit: `feat(vouchers): add customer deposits register and hold actions`.
Suggested backend commit: `feat(deposits): complete register queries and validate whole-source transfers`.

No builds, tests, lint, browser automation, database commands, migrations, snapshots, commits, pushes or deployment commands were run. Only source/documentation/static-parser/XML/Git/recipe-drift inspection was performed.

## 2026-12-08 — Collection through settlement and refund

The owner authorized implementation after review. The [cycle contract](CUSTOMER_DEPOSITS_CYCLE_CONTRACT_FREEZE.md) records the supported collection, allocation, refund and journal workflow, action permissions, and acceptance figures. It supersedes this review's earlier boundary for use and journal actions. The later Payment source freeze already governs the Refund entry.

| Area | Source finding and reconciliation |
| --- | --- |
| Collection | Booking, Rental Agreement and Lease Agreement own linked collection. Their Add Deposit creates a draft receipt/journal. Receipt Approval Status owns approval and posting. The register now links to standalone Receipt Create with the Deposit Receipt type selected. Its return uses the existing route access guard. The generic register CRUD is inappropriate for registering new cash. |
| Register and reports | Scope remained the existing grid and applied-search contract. A posted-source flag allows balance actions for a held or expired positive balance. Gross deposit, use, refund and balance remain separately presented. Transfer remains gated by absence of prior use/refund. Receipt source dates still govern filtering, so older deposits can appear after clearing the current-month range. |
| Use | The row action queries eligible invoices for the same customer and branch as the saved deposit. Invoice amounts come from the posted receivable debit and effective allocation rows, and the same rules run again at save. The Payment and Receipt Allocation pattern displays all eligible invoices and saves their entered amounts together. The existing writer and allocator own the journal, internal receipt and allocation. |
| Refund and journal | The retained Refund workflow writes one refund event per posted voucher. The shared journal dialog reads the posted collection, use and all matching refund-event journals. It distinguishes movement types, including each partial refund, rather than depending on the last refund link. |
| Institutional evidence | Speed guide and extracted list code confirm the Use and Refund action pattern. The pinned Odoo rental guide corroborates collection and refund as separate steps. Sigma's frozen accounting and access contracts supply the amounts, posting and branch rules. The existing screenshot evidence remains limited to the register and hold or transfer dialogs. |

The six base overrides remain scoped. Add, Update and Remove validate the owned document and saved financial evidence. AddList and UpdateList perform those checks in a single transaction and reject invalid or repeated rows. GetMany continues to forward the generic list contract into the register projection. The receipt, deposit, journal and shared allocator remain the mutation owners. No new tables, index, mapper profile or data migration is required. The list and reports retain their existing bounded paging. The Use quote removes the allocation write lock from the read path and batches ledger line and allocation reads; the writer limits its candidates to the submitted invoice IDs. Real-data latency and query plans remain unmeasured.

Manual acceptance covers the exact figures in the cycle contract, both an active and a read-only branch, hidden actions before source posting, unchanged report filters, keyboard and RTL behavior, and the desktop and narrow layouts. Validation requires the base currency, open posting period, active branch, linked receivable and deposit liability, an approved posted invoice, and a configured refund payment method. Use test data and verify the actual ledger after each movement.

### Verification and handoff

| Layer | Executed check |
| --- | --- |
| Frontend build | `ngc -p tsconfig.app.json --noEmit` succeeded. The scoped Karma test bundle also built successfully. |
| Frontend tests and lint | Headless Karma ran the two Customer Deposit specs and the Receipt details spec using a temporary scoped spec configuration. All 32 passed. ESLint passed the changed frontend files. |
| Backend build and tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --output <isolated-directory>` built ServerAPI and the test assembly. The focused rerun passed all 12 deposit tests for read/write branch rules, exact invoice balances, prior partial refunds and PDC transfer. The initial wider run passed 50 of 52. One synthetic account seed was corrected and its test passed in the focused run. The separate receipt/payment report test `Companywide_structural_probes_do_not_remove_the_published_receipt_or_payment_branch_scope` still returned an empty collection at line 120 on isolated rerun. Its report implementation and fixtures were outside the changed source scope. |
| Source | Scoped Git diff and whitespace checks passed with the repository's Windows line-ending convention. The Deposit controller documentation XML parsed and its Use Context route matched the implementation. |
| Operational acceptance | No application UI acceptance, live transaction, deployment, database migration or SQL timing run was performed. The running ServerAPI process held its output files, so verification uses a separate local output directory. |

Suggested commits:

- Frontend: `feat(deposits): add receipt entry, invoice use and journal actions`
- Backend: `feat(deposits): scope invoice allocations and reconcile refund journals`
- Documentation: `docs(deposits): record the collection-to-refund workflow`

## 2026-12-08 — Row actions from the two Speed screenshots

The screenshots confirm a row menu with View, Use Deposit, Refund, Extend, Transfer, Edit, Delete, Print and Journal, with fewer financial actions on some rows. The Speed screen guide and extracted list code confirm the separate View and Print operations. The frozen [row-actions contract](CUSTOMER_DEPOSITS_ROW_ACTIONS_CONTRACT_FREEZE.md) records the owner decision to delete an eligible unapproved receipt and deposit together.

| Action | Reconciliation |
| --- | --- |
| View and Print | Shared EditorDialog. The dialog reads one saved row through the existing Search endpoint using the deposit ID independently of screen filters, then presents its balances and status. The Print action previews an individual statement through the shared print session. |
| Edit | Shared action form with persisted hold duration and notes. The action context requires the update grant when it returns notes. Existing Update owns the two metadata fields and still checks the saved deposit state and transaction scope. |
| Delete | Shared confirmation names the deposit and explains that both records will be deleted. The existing Delete endpoint now delegates to Receipt Service, which resolves the deposit inside its existing financial write lock. It cleans the receipt, matching wrapper and draft journal in the same transaction. Posted and used records are rejected. |
| Workflow and layout | Existing Use, Refund, Extend, Transfer, Journal and Approval Status contracts remain the authority. The menu uses shared ActionButton ordering and the prior filter layout. Speed's visible controls and current Sigma rules supply the scope. No indexes, schema, or real data were changed. |

Verification: the Headless Karma bundle built and all 22 Customer Deposit component tests passed. ESLint passed the Customer Deposit source/templates, guide and vocabulary. The isolated ServerAPI and BranchAccess build completed through `dotnet test` with all 13 focused tests passing, including removal of the unapproved receipt/register/draft journal and preservation of the posted receipt/register/journal. Scoped diff and whitespace checks passed with the repository's line ending convention. Application acceptance and native printer output remain pending.

Suggested frontend commit: `feat(deposits): add view, edit, print and confirmed draft deletion actions`.
Suggested backend commit: `fix(deposits): delete draft deposits through the receipt owner`.
Suggested documentation commit: `docs(deposits): record screenshot-backed row actions`.

## 2026-12-11 — Rental Agreement Add Deposit opens with an empty body

The Rental Agreement row action mounted the dialog for the selected agreement. After lookup completion, the Details panel existed in the DOM with a client height of zero. The content-sized dialog contained two nested zero-basis flex containers, which collapsed the form. An isolated Angular component test reproduced the zero-height panel before the correction and passed after it.

| Concern | Owning block and reference | Source reconciliation |
| --- | --- | --- |
| Action dialog and record identification | Shape 09, UI13, Workshop Job `close-job.component.html` | The existing `EditorDialog` supplies the title, agreement subtitle and actions. |
| Content sizing and scroll | UI13/08, Item Return `details.component.html`, shared `sigma-u-flex-fill` | The body, form and tab panels use the shared auto-basis utility. The existing tab panel retains overflow ownership. |
| Initial reads and workflow | UI22 and the frozen deposit cycle contract | The change affects layout. The existing lookup feedback, agreement scope, save command and receipt approval path continue to apply. |

Angular application compilation passed with `ngc -p tsconfig.app.json --noEmit`, and `ng build --configuration=development` produced a local bundle. The focused Chrome Headless test passed after the correction using a temporary TypeScript configuration limited to the dialog spec. The default spec configuration reported existing type errors in other tests. ESLint passed for the changed template and spec. Acceptance in the running Sigma application remains pending.

## 2026-12-11 — Rental Agreement Add Deposit field layout

The owner requested a clearer distribution of fields in the Add Deposit dialog. Keep deposit information, payment or instrument details, and notes in reading order. Give the written amount a full-width row, group collection controls together, and keep the existing Documents tab for attachments.

| Concern | Owning block and reference | Target composition |
| --- | --- | --- |
| Grouping and responsive fields | Shape 09, UI13, Workshop Job `close-job.component.html` | Compact `FormSection` cards and the shared editor grid, with the standard narrow-screen columns. |
| Conditional payment details | UI13 and the frozen deposit cycle contract | Project the agreement's existing collection controls into the instrument grid. Preserve the form controls and conditional rendering rules for each method. |
| Dialog sizing and scroll | UI13/08, Item Return `details.component.html` | Keep the content-sized shared dialog and one scrollable tab panel. |

The development build succeeded with `ng build --configuration=development`. A scoped `ng test` run with Chrome Headless passed all six Rental Agreement and Booking deposit tests. The Agreement specs covered visible form height, field order, the full-width written amount, horizontal overflow and conditional cheque and authorization fields. ESLint passed for the six changed TypeScript and template files. The scoped source diff passed whitespace checks. Visual acceptance in the running Sigma application remains pending.

## 2026-12-11 — Rental Agreement Add Deposit opening latency

The Rental Agreement list mounts the Add Deposit dialog for the selected row. The form previously waited for a `forkJoin` of branch, payment method, bank and common settings reads. The base currency policy started only after this group and the separate agreement details read completed. Bank choices apply only to bank transfer. The base currency read uses company policy and has no dependency on the agreement customer.

| Concern | Owning block and reference | Target composition |
| --- | --- | --- |
| First render and loading | Master5/02, UI22 and Shape 09, shared `EditorDialog` and `ReferenceLookupStatus` | Render the form immediately. Keep local loading feedback and the existing save guards during required reads. |
| Request dependencies | UI2 and Master5/02, Receipt `loadDropdown` and shared `DocumentCurrencyComponent` | Start the base currency policy with the agreement and required lookups. Branch and payment method retain scoped cache reads and watches. Common settings retain their singleton cache. Request the direct bank lookup only for bank transfer and make it retryable. |
| Agreement validation | Frozen customer deposit cycle contract, Rental Agreement details and AddDeposit services | Retain the source customer and branch checks and the existing save transaction. The full agreement details read remains on the preparation path. |
| Currency readiness | UI19 and shared `DocumentCurrencyComponent` | Validate a read-only base currency against the actor context of the base policy. A conversion snapshot is required for the editable selection path. |

The cold opening path starts five reads where it previously started six across two stages. The direct Bank/GetSelect read now starts only after the PaymentMethod/GetById response identifies a transfer. Existing cache hits can further reduce the number of actual requests. No schema or query changes were needed for this correction.

The development build succeeded with `ng build --configuration=development`. The focused Chrome Headless run passed all 29 tests across the Rental Agreement deposit dialog and shared Document Currency access specs. The opening tests held responses pending to verify presence of the form and a concurrent currency request, and covered transfer lookup failure, retry and subsequent save readiness. The currency access test covers rejection after an actor change. ESLint passed for all five changed TypeScript and template files. Live network and end-to-end timing remain pending.

## 2026-12-11 — Add Deposit duplicate loading and agreement read

| Concern | Owning block and reference | Target composition |
| --- | --- | --- |
| Opening feedback | UI22/01 and Shape 09. Workshop Job `close-job`, shared `EditorDialog` and `ReferenceLookupStatus`. | The agreement deposit dialog owns visible readiness feedback on both tabs. Document Currency delegates its lookup feedback to the parent and retains its policy and retry behavior. Save uses the dialog overlay. |
| Source context | UI5, BE7, Master5/02, frozen deposit cycle. `RentalAgreementListVM` and `RentalAgreementLifecycle`. | Publish the Add Deposit prerequisite with the scoped list row and use its effective branch. Remove the full agreement detail read from opening. Keep the authoritative AddDeposit validation and transaction. |

The opening component test held the reads pending and observed two loading indicators and one full agreement request before the correction. It observed one loading indicator and zero agreement detail requests afterward. Cold opening starts four reads instead of five, before cache reuse. The remaining branch, method, settings and base currency reads retain their existing owners and cancellation. The dialog retries a failed currency policy from either tab. The list exposes `CanAddDeposit` based on transaction branch access, the open and nonvoid state, and the presence of a customer. Save continues to read the live agreement and validate its state, customer and branch. Both frontend and API must use the updated list contract. There is no database migration.

`ngc -p tsconfig.app.json --noEmit` passed. Scoped Chrome Headless passed all 38 tests across the Add Deposit, list access and Document Currency access specs. ESLint passed for the nine changed TypeScript and template files. The bilingual in-app deposit guide describes the row prerequisites and retry. Live verification on the running application and elapsed-time measurement remain pending.

The focused `dotnet test` run built the API and passed `Wave1_permissions_list_flags_void_and_unclose_cleanup_work_as_designed`. A temporary MSBuild input excluded `RequiredExecutionBranchMigrationTests.cs` from that run because it refers to the missing `updateauth` migration type. The migration test and project configuration were left intact.

Suggested commits:

- Frontend: `fix(rental): consolidate add deposit loading`
- Backend: `fix(rental): return deposit eligibility with agreement rows`
- Documentation: `docs(deposits): record add deposit loading verification`

## 2026-12-11 — Restore Rental Agreement Add Deposit action

The owner reported the action was missing. Both menu visibility and execution depended on a new `CanAddDeposit` response field introduced in the preceding round. A manageable agreement row without that field reproduced the failure. Restore the established `CanManage` row contract as the sole business-state condition for the menu and retain the existing action permission and transaction branch rules (UI7/02). The dialog still uses the effective branch from the list and skips a full agreement read. The AddDeposit write continues to validate the live customer, agreement state and branch.

The proposal to add `CanAddDeposit` to the list response was removed from both layers. The previous opening and single-loader changes were retained. The new regression test failed against the new-field dependency and passed after restoring the list rule, including the branch passed to the dialog. Angular application compilation passed with `ngc -p tsconfig.app.json --noEmit`. All 38 scoped Chrome Headless tests and the four-file ESLint check passed. The in-app guide distinguishes row action availability from the customer validation at Save. Live verification remains pending.

Suggested commits: frontend `fix(rental): restore add deposit row action`, documentation `docs(deposits): record restored rental action eligibility`.

## 2026-12-11 — Connection error presentation

| Concern | Owner and source reference | Reconciliation |
| --- | --- | --- |
| Shared connection feedback | UI22/04 and `errorInterceptor` / `ApiErrorDialogService` | Present a Sigma API transport failure through one shared connection dialog, including requests that own their ordinary inline errors. Keep forwarding the failed HTTP response and respect the request's publication guard. |
| Inline retry | UI22 and shared `StateMessage` / `ReferenceLookupStatus` | Suppress a duplicate inline connection message while retaining action and retry state. Retain ordinary inline errors. |
| Startup lookups | Shared reference cache, document currency policy, shell and Access Status | Preserve the globally presented error key through cache refresh, currency and both access recovery views. Rental Agreement Add Deposit retains the currency retry and save readiness checks. |

The focused Chrome Headless run passed 61 tests across seven specs. It covered one dialog for three failed transport requests with mixed presentation ownership, ordinary inline server errors, and recovery of Add Deposit save readiness when its currency policy is retried. The Access Status test reproduced a duplicate inline alert and then verified that only Retry remained on the page after the shared dialog opened. The 401 session test now checks the existing request-owner loading cleanup contract. The API dialog's forbidden-response tests also verify that permission-code arrays use their existing permission messages. The bilingual in-app guide describes the connection message and retry action. Live offline verification remains pending.

The development bundle build passed with `ng build --configuration=development` on the earlier implementation. Its generated files predate the final shell, Access Status and user-guide changes. Angular application compilation passed with `ngc -p tsconfig.app.json --noEmit` after the shell change. The final focused test bundle compiled Access Status and exercised its retry. ESLint passed for the 16 scoped TypeScript and template files. The scoped frontend and documentation diffs passed whitespace checks.

Suggested commits are `fix(ui): consolidate API connection feedback` for the frontend and `docs(deposits): record connection feedback verification` for documentation.

## 2026-12-11 — Fully consumed cash deposit actions

The owner supplied the Refund, Extend and Transfer dialogs as functional evidence and clarified that all three entries must disappear after the deposit is fully used. Speed's Deposits guide and C1295 identify the same three operations on held rows. The existing cycle contract governs the posting and transfer rules.

| Concern | Owner and reference | Decision |
| --- | --- | --- |
| Visibility | UI7/02, shared `ActionButton`, `CustomerDepositsComponent.actions` | Use the server's three existing eligibility flags. Refresh the applied search after a successful action. |
| State and balance | Master4, `CustomerDepositService.UseDepositCoreAsync` and `SearchDepositsAsync` | Full use records `Settled`. A monetary row with its face amount fully consumed also fails the Extend balance check if it is still marked In-Hold. Existing Refund and Transfer guards already reject that row. |
| Stale Extend request | BE8, Shape 09, `CustomerDepositService.GetActionContextAsync` and `ExtendDepositCoreAsync` | Apply the same remaining-amount condition during dialog preparation and inside the existing write lock. The instrument-specific hold rules continue to use their own state and expiry. |

Transfer remains a whole-deposit operation for an eligible unused source. A partially consumed deposit can still be refunded up to its available balance and extended when otherwise eligible. Receipt approval continues to govern the monetary settlement path. No schema or accounting changes are required.

The regression first returned `CanExtend = true` for a 100 deposit with 100 consumed and zero available. The corrected register and dialog context suppress Extend for that row and the service rejects a direct Extend request without changing its hold days. The tests also cover normal Settled status, partial and untouched balances, and the existing receipt and PDC transfer paths.

The focused `dotnet test` run for `SiGma.BranchAccess.Tests.csproj` built the business and API projects and passed 12 tests selected by `CustomerDepositAvailabilityTests`, `Deposit_transfer_enforces_target_status_capacity` and `PdcDeposits_are_counted_in_held_scope`. The same temporary MSBuild exclusion used earlier bypassed the unrelated migration test referencing the missing `updateauth` type. The Angular `ng test` bundle compiled and all 28 Customer Deposit list and action tests passed in Chrome Headless. ESLint passed for the bilingual guide file, and the scoped source and documentation whitespace checks passed. The application and SQL Server were not used for verification.

Suggested commits are `fix(deposits): block extension after full consumption`, `docs(ui): explain cash deposit action availability` and `docs(deposits): record consumed-balance verification` for the backend, frontend and review repositories respectively.

## 2026-12-11 — Short Extend label

The owner reported that the long Extend label still appeared. UI23 applies runtime catalog values after the bundled dictionary. Component tests reproduced the old label in both the UI7 action menu and UI13 editor title with that value in the runtime dictionary. Both surfaces now use `customerDeposits.extendAction`, exported as `Extend` and `تمديد`. The catalog extraction verified both languages. The focused Angular test bundle built successfully and all 30 list and dialog tests passed in Chrome Headless. ESLint passed for the five changed files. Live verification remains pending. Suggested frontend commit `fix(deposits): use the short Extend label`.

## 2026-12-11 — Transfer the remaining cash balance after use

The owner authorized the change and supplied Transfer, Extend and Refund screenshots as functional references. The Speed deposit guide and C1299 establish the agreement picker and transfer submission. The pinned Odoo deposit guide corroborates collection and refund. The [cycle contract](CUSTOMER_DEPOSITS_CYCLE_CONTRACT_FREEZE.md) defines Sigma's remainder transfer and accounting behavior.

| Concern | Owner and reference | Reconciliation |
| --- | --- | --- |
| Transfer and Extend editors | UI7, UI13 and Shape 09, Workshop Job `close-job` and shared `EditorDialog` | Transfer shows the current agreement, target picker and server-quoted remainder. Extend presents the old and new days in the same two-column editor grid. The dialog title and deposit subtitle use the shared shell. The refund screenshot remains a functional reference for the existing refund workflow. |
| Remainder and exact quote | Master4, UI19 and BE8, `CustomerDepositService` | Search, context, candidate lookup and the locked transfer writer agree on posted cash, existing usage, positive remainder and In-Hold status. A stale gross amount is rejected. The API serializes the quote as decimal text and the Angular form returns that quote without numeric conversion. |
| Assignment history | BE15 and the existing Audit Trail, `BalanceAgreementId`, `RentalAgreementReceiptScope`, `BookingReceiptScope` | The destination is an eligible agreement for the customer in the receipt's branch. The original receipt and application receipts retain their links. The assignment, two agreements and transferred amount are audited in the existing transaction. Held reads and later refund or use attach to the current assignment. The move creates no accounting entry or approval. |
| Schema | `CustomerDepositConfig`, `20261211024320_AddCashDepositBalanceAgreement` | One nullable agreement FK and its index. The generated script adds only these objects and the migration history entry. The scoped migration was applied to the verified hosted experimental catalog in the recovery below. |

The initial frontend regression sent the original 100 instead of the quoted 50.25. The final focused Angular bundle built and passed 31 Customer Deposit list and dialog tests. ESLint passed for seven scoped frontend files. The scoped API build and EF SQL generation succeeded. The focused .NET run passed 12 tests, including a posted cash deposit with 50 used, a rejected stale transfer quote, the successful move of the 50 remainder, preserved source receipt links and the tracked audit action. The unrelated migration test referencing the missing `updateauth` type was excluded using temporary MSBuild input. The bilingual in-app guide reflects the new behavior.

Suggested commits are `feat(deposits): transfer a partially used cash balance`, `feat(ui): show the transferable deposit balance` and `docs(deposits): reconcile cash balance transfers` for the backend, frontend and review repositories respectively.

### Deposits Search HTTP 500 recovery

The owner supplied SQL Server error 207 from `GET CustomerDeposit/Search`. A read of the running API's verified experimental catalog `db_a82a9c_sigmaoperations1` on `SQL5106` matched the reported trace and confirmed that the baseline was registered while `CustomerDeposit.BalanceAgreementId` and its migration were absent. The updated register query already referenced the new relationship.

Applied only `20261211024320_AddCashDepositBalanceAgreement` with the reviewed EF-generated SQL. The guarded transaction confirmed the expected prior history, the nullable column, the index, the trusted FK and both migration IDs before committing. All 44 existing deposit rows were preserved. A separate SQL connection read all 44 rows through the new agreement join and confirmed the migration marker. Browser verification of the Deposits page remains pending.

## 2026-12-11 — Refund action screen source review

The review starts with an eligible Customer Deposit row and follows Refund through the action context, payment and bank choices, submit, balance refresh, journal and refund report. It covers screenshot fields and outputs, source/branch/approval, amount and method validation, concurrency and retry, money persistence, loading, responsive layout and data readiness. General Payment creation, other deposit actions and new accounting or cancellation flows are outside this review. Application, browser, stored-row and test execution are pending for this review. The supplied screenshot is functional evidence. Speed's Deposits guide and C1290 establish a remaining-balance default, payment notes and a print preview after saving its payment. The pinned Odoo rental guide documents a separate refund through a credit note and establishes neither the Sigma screen layout nor its posting contract. The governing Sigma decision is the source-owned workflow in [Payments source workflows](PAYMENTS_SOURCE_WORKFLOWS_CONTRACT_FREEZE.md) and the [deposit cycle](CUSTOMER_DEPOSITS_CYCLE_CONTRACT_FREEZE.md).

| Coverage | Owner and source | Result |
| --- | --- | --- |
| Open and authorize | UI7/26 and BE9. `CustomerDepositsComponent.actions`, `CustomerDepositController`, `BranchOperationRules`, `BranchScopeRegistry` | `CanMoveBalance` exposes Refund for an In-Hold, nonvoid deposit with a posted source and positive balance. The operator needs the deposit action and read/lookup grants in the UI. The POST is transaction-scoped to the saved deposit and revalidates the source. The bank selector needs its own lookup grant. The source-action shortcut from the older Payment contract has no corresponding route link in the current Payment list. |
| Form and source context | UI09/13/17/19. Shared `EditorDialog`, Workshop Job `close-job`, `CustomerDepositActionComponent` and `GetActionContextAsync` | Date defaults to today. Amount, method and notes are editable and a bank is shown for transfer. The read provides available amount, branch ID and scale. The form omits the visible customer, current agreement, branch name, currency code, original/used/refunded breakdown and amount in words. Amount and notes start empty. Preserve source-owned identity and show it read-only. A default equal to the available balance can remain editable for a partial refund. |
| Workflow and state | Master4 and BE15. `GetLiveSourceAsync`, `RefundDepositCoreAsync`, `JournalVoucherResolver`, `GetVoucherDetailsAsync` | The source receipt must be approved and its ledger posted, or the linked PDC must be cleared with eligible posting, or the opening source must have a live posted journal. Refund debits the original liability and credits the selected disbursement account after period validation. A partial refund leaves In-Hold. A full refund stores Refunded and the register displays Settled. Due To Return derives its eligibility from source date and hold days as a read filter. The refund guard consumes the saved In-Hold state. The same transaction saves the journal, consumed amount and a separate refund event. The action posts immediately. The register's Approval Status tracks the deposit record independently. Journal and the collection/refund report read the saved events. |
| Output | UI13/20 and the frozen Payment source contract. `RefundDepositCoreAsync` and `CollectionRefundDetailReportService` | Save records a refund event and posted journal and returns the deposit ID. The screenshot's Create New Payment and Save and Print reflect Speed's payment owner. Sigma has no separate Payment voucher or print action on this dialog. A print feature should first identify the refund proof to print and use the saved event and journal as its evidence under the current contract. A new Payment workflow needs a separate posting decision. |
| Opening and error ownership | UI2/22/28. `CustomerDepositActionComponent.load`, `readBanks`, `save`, `BankService` | Context and method choices are required direct reads. The direct, uncached bank read also joins the opening batch whenever Bank.Lookup is granted, even for cash. A bank failure is only visible on transfer, where there is no bank-specific retry. A failed required read has a dialog retry. The write uses inline feedback, restores entered values on failure and refreshes the applied list on success. The dialog renders its saving overlay and the same write also increments the global loader. Browser evidence is needed to count what is visible. |
| Responsive and accessibility | UI13/27/29. `action.component.html`, shared editor and `styles.scss` | General grid intervals are four columns above 1024px, two at 701–1024px and one at 700px and below. The dialog has a 640px target width, labels for editable controls, a scrollable body and shared footer. Verify long Arabic branch/customer names, exact cents, validation and the conditional bank field at both breakpoints, in both directions and themes. Browser acceptance remains pending. |
| Evidence and overrides | Master5/7 | No new model, route, records or implementation edits in this review. The inherited Bank/GetSelect call and the Payment method lookup wrapper were traced to their HTTP routes. Provider tests exist for the register and Angular refund form. No fresh test result or stored-row reconciliation is claimed. A representative dataset needs an approved deposit, open period, linked liability and cash/bank accounts, a usage and a previous refund. |

### Findings and acceptance priorities

1. **High — stored balance precision.** The refund event uses `decimal(22,6)` and server validation accepts the base currency's configured precision up to six places. `CustomerDeposit.UsedAmount` is `decimal(18,2)`. A legal three-place refund such as 0.125 can change the journal and refund event at three places while the deposit's cumulative amount is stored at two. Search, the next refund cap and transfer then consume the rounded figure. Align storage with the existing money policy and verify persisted values across successive small refunds and final settlement. No current data loss was measured in this review.
2. **High — payment-method rules differ across the request boundary.** The UI requires a method and consumes `GetPaymentOptionsAsync`, which excludes cheque. `RefundDepositVM` permits a null method, and `RefundDepositCoreAsync` then credits the default collection account. A compatible active cheque method submitted directly can also reach the ordinary posting path. Align the server with the same eligible payment-method owner and any explicit exceptions. The bank path checks activity and a linked account. Verify bank and source currency compatibility as part of the same contract since the refund posts in the company base currency and the writer does not compare the bank currency explicitly.
3. **Medium — opening delay and recovery.** Hold the bank response pending while opening a cash refund. The form currently waits for that optional response. Load bank choices when Bank Transfer is selected and provide retry for that lookup while retaining entered values.
4. **Medium — missing decision context and print contract.** Show customer, effective agreement, source branch, currency and original/used/refunded/available figures above entry controls. Use the exact amount-in-words preview if adopted. Preserve the source branch as authoritative, including after a balance transfer. Decide whether a future Save and Print produces a refund acknowledgement or journal output before introducing it.

Acceptance scenarios are a full cash refund, a partial cash refund after use and earlier refund, a bank transfer with an eligible bank, a fully consumed or expired row, and a changed balance during an open dialog. Verify the liability and payment accounts, exact refund total, saved event and journal, method and branch denials, interruption and retry without duplicate submission, and the updated register and report. A lost-response retry of a permissible partial amount requires a separate idempotency check because the current transaction lock serializes requests and the amount check then reads the latest balance. The sample calculation is `300 − 100 used − 50 refunded = 150 available`. A refund of 150 closes the balance and a refund of 151 is rejected. Application acceptance for these scenarios remains pending.

### Refund screenshot follow-up

The owner clarified that the screenshot's details should be implemented. UI13 Shape 09 and the existing Workshop action-dialog reference govern the shell. The refund form now shows date and collection branch, customer and effective agreement, the original, used, refunded and available amounts, editable refund amount, base currency code, amount in words, method and notes. The server supplies the context. The amount starts at the available balance, notes start with the deposit number and the source branch remains read-only. The conditional bank field retains the existing validation. The in-app guide documents these fields.

Save and Print uses the same refund command and opens a refund confirmation with the journal reference returned after successful posting. The shared report print session prints the confirmation and offers a repeat print before closing. The refund still uses the existing posted journal and refund event as its evidence. No separate Payment voucher, posting change or migration is introduced in this presentation slice. Balance precision, payment eligibility and bank lookup performance from the source review remain follow-up items. Browser and physical print acceptance remain pending.

The initial Angular test reproduced the missing context and blank defaults. The final `ng test` bundle passed all 33 Customer Deposit list and action tests in Chrome Headless, including the saved confirmation and the failed-save print guard. ESLint passed for eight scoped frontend files. `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore` succeeded. Suggested commits are `feat(deposits): return refund context and journal reference`, `feat(ui): complete refund details and print confirmation` and `docs(deposits): record refund screenshot follow-up`.

### Refund field visibility and method reconciliation

The owner requested the same conditional inputs as Payment and reported that branch and customer were out of view in Refund. The short-dialog regression reproduced automatic scrolling from `CustomerDepositActionComponent.onShown` to the Refund Amount control. The experimental SQL read for the previously supplied deposit ending in `815333` confirmed both source names exist. The opening focus now preserves the top of the dialog with customer and source branch before the agreement and amounts. Validation can still move focus into the form after submission.

| Concern | Owner and reference | Reconciliation |
| --- | --- | --- |
| Layout and opening | UI09/13/17/19/27, shared `EditorDialog`, `FormSection`, and Payment details | Deposit Details groups the read-only identities and balance. Refund Details groups the date, exact amount and words, method fields and notes. The opening position keeps the first section visible on short viewports. |
| Conditional inputs | `PaymentDetailsComponent`, `ReceiptDetails`, `isCardPaymentType`, `parseMonthValue` | Cash has no extra inputs. Bank Transfer shows an active-bank selector with deferred loading and retry. Card methods show transaction number, last four digits and expiry month. Changing method clears the previous values. Receipt retains its batch and fee fields and uses calendar month formatting and serialization for card expiry. |
| Authorization and accounting | BE8/9/15, `PaymentMethodEligibility`, `RefundDepositCoreAsync` | The command checks active payment eligibility and source branch, and rejects missing or cheque methods. Bank Transfer requires an active bank and uses its linked disbursement account. The command saves only the applicable new values on the existing refund event, with the same journal and refund state transitions. The source summary remains read-only. |
| Schema | `20261211032451_AddDepositRefundPaymentDetails` | Four nullable fields, one bank index and one restricted bank FK. The guarded migration ran on `SQL5106` / `db_a82a9c_sigmaoperations1` after verifying its two baseline entries and reviewing the generated SQL. A separate connection confirmed the new history entry, four nullable columns, the index and trusted FK. All 44 deposits and the one existing refund event were preserved. |

The Angular `npm run build -- --configuration development` build succeeded. The Angular `ng test` run with the Customer Deposit list and action specs passed 35 tests in Chrome Headless. The expanded run with Payment and Receipt details passed 118 of 122 tests, including the relevant method fields and saved expiry assertions. The four failures were three Payment layout and CSS assertions and the Receipt allocation retry assertion. ESLint passed for ten scoped files. The Server API `DepositRefund` configuration built during EF scaffolding and script generation. The scoped `SiGma.BranchAccess.Tests.csproj` run passed 12 deposit availability, transfer and held PDC cases. It used a temporary exclusion for the unrelated migration test that references the absent `updateauth` type.

The additional `dotnet vstest` filter for the collection and refund report classes passed 10 of 12 tests. `CustomerCollectionReportTests.Restricted_branch_rows_and_options_exclude_hidden_financial_vouchers` and `CollectionRefundDetailReportTests.Companywide_structural_probes_do_not_remove_the_published_receipt_or_payment_branch_scope` expected a visible receipt/payment section and received an empty collection. These tests exercise report branch filtering outside the method detail changes.

Browser acceptance of the running application, a posted refund for each method and physical printing remain pending. The earlier balance-precision and retry-idempotency findings remain open. The bilingual guide describes the method fields and the source context at the top of the dialog.

Suggested commits are `feat(deposits): validate and store refund payment details`, `fix(ui): keep refund context visible and align method fields` and `docs(deposits): reconcile refund payment methods` for the backend, frontend and review repositories respectively.

## 2026-12-11 — Deposit action visibility by collection type

The owner asked why Use Deposit is absent for Bank Transfer - Receipts and requested a review of every action family. The review followed the menu predicates and action permissions to `SearchDepositsAsync`, scoped context readers and write guards. It compared the source conditions with a read-only SQL Server query on the verified experimental catalog `SQL5106` / `db_a82a9c_sigmaoperations1`, subscription 1007. The query covered all 44 current deposit rows. No application actions or SQL writes ran during this slice.

The exact Bank Transfer - Receipts row `CUSTOMERDEPOSIT-639325105030416640` links to Deposit Receipt `-0033`. Its recorded amount is AED 132, consumed amount is zero, receipt approval is NotApproved, and its journal is unposted. The register correctly returns zero available. The two ordinary Bank Transfer rows are a draft for AED 131 and a posted, fully consumed deposit for AED 100. The method label and its Receipts suffix do not participate in balance action eligibility.

| Saved method or source | Rows | Pass the register's Use/Refund balance and source predicate | Main eligibility |
| --- | ---: | ---: | --- |
| Bank Transfer and Bank Transfer - Receipts | 3 | 0 | Two unapproved receipts and one fully consumed receipt. An approved, posted, nonvoid Deposit Receipt with an In-Hold positive balance qualifies regardless of its method label. |
| Cash and Cash - Receipts | 10 | 3 | The three eligible rows have live collections and a held remainder. The remainder transfer after use is currently defined for eligible posted cash only. |
| Credit Card and Credit Card - Receipts | 6 | 4 | Two draft collections have zero available. These are collected card receipts, with independent card authorization rows below. |
| Debit Card and Debit Card - Receipts | 3 | 1 | Two draft collections have zero available. |
| Card Refund and Card Refund - Receipts | 2 | 0 | Both source receipts still await approval and posting. |
| Other and Other - Receipts | 2 | 0 | Both source receipts still await approval and posting. |
| Receivable cheque | 6 | 2 | Two cleared, posted collections qualify. Three remain pending and one bounced. |
| Opening balance cash and cheque | 2 | 2 | Both have held balances and live posted opening journals. The register disallows transfer from opening balance under the frozen contract. |
| Guarantee Cheque | 4 | 0 | Three held instruments use Return Cheque, Extend and eligible whole-instrument Transfer. The returned instrument has closed movement actions. |
| Pre Authorization | 6 | 0 | Four live authorizations use Renew, Record Capture and eligible whole-instrument Transfer. One expired, and one settled after capture. The collected receipt carries the financial balance after capture. |

| Action | Current gate |
| --- | --- |
| View and Print | Register View and Search grants on the saved row. |
| Use Deposit and Refund | Live source with an In-Hold positive remainder. UI26 also gates each operation through its own grants. Use context additionally requires eligible base-currency allocation, tenant and branch scope, and the customer receivables account. Invoice availability is shown inside the dialog. |
| Extend and Transfer | Extend accepts an In-Hold deposit with recorded remainder or a held guarantee cheque. Transfer accepts supported held, unused sources and live instruments, subject to target validation. The partially used remainder path is restricted to eligible posted cash by the earlier explicit owner decision. |
| Return Cheque, Renew and Record Capture | The current held instrument type and corresponding context determine the action. Capture validates the approved and posted card receipt that confirms terminal collection. |
| Edit and Delete | Edit allows non-instrument, nonvoid In-Hold or Expired records. The draft receipt fields use the new receipt eligibility context. Delete requires the narrower unused draft-receipt conditions and receipt Delete permission. |
| Journal | Its own view grant opens the existing journal read across collection, use, refund and linked capture. The menu currently offers this entry even for a row with no journal. |

Two state mismatches were reproduced in the evidence. Cash deposit ending `559306` still stores In-Hold after its linked receipt and journal were voided. The bounced cheque deposit ending `902548` also stores In-Hold. Both correctly have zero available for Use/Refund, but the published Extend and unused Transfer predicates can admit them because those guards use the wrapper state and recorded remainder without excluding the terminal source state. Their locked commands reuse those same insufficient predicates. These are separate findings from the expected Bank Transfer behavior. The Journal menu on uncollected custody or pending cheque rows can also lead to an empty dialog. The twelve monetary rows passing the register predicate show source eligibility before applying any specific user's action grants. No posted, held, non-base direct collection matched this test catalog read.
