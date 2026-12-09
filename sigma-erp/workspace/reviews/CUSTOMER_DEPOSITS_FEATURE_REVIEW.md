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
| Use | Previously the write existed without an Angular entry, and the available-invoice read listed the customer's journals by document total across viewable branches. The row action now queries one deposit's scoped eligibility. Invoice amounts come from the actual receivable debit and effective allocation rows, and the same rules run again at save. The UI records one invoice per action. The existing atomic writer and allocator own the journal, internal receipt and allocation. |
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
