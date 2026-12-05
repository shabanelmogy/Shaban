# Transportation invoice generation — Speed parity plan

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-03 |
| Phase | Draft generation and approval path implemented. Source and development schema verified. |
| Scope of freeze | Transportation classification, source identity, accounting configuration, and the operating choices accepted below. Historical agreement eligibility and the generation API require the remaining contract and persistence work. |

## 1. Outcome, scope and evidence

From unified **Invoices → Invoice Type → Transportation**, open the generator immediately. Load eligible billing periods on entry, select individual periods or all displayed eligible rows, generate invoices in a batch, and show the invoice number or error on the corresponding row. Close to the unified list with its previous query state. View and permitted invoice actions remain in that list. Include an auditable source and financial lifecycle. Exclude unrelated voucher types, generic Transportation trip-screen redesign, new collection workflows, and close-time automatic billing unless separately confirmed.

| Evidence | What it establishes | Coverage in Sigma |
|---|---|---|
| Attached captures 444 and 555 | Agreement, Customer, Start Date, Period, Invoice No, select-all, row selection, Generate and Close. Several periods for one agreement and a visibly partial first period. | Missing on the live creation route. |
| [Speed analysis guide](../../references/speed-analysis/2026-10-27/Speed_Analysis_Guide.md#L220), [Invoices screen guide](../../references/speed-analysis/2026-10-28/sidebar/18-vouchers/screens/01-invoices.md), [index controller](../../references/speed-analysis/2026-10-28/readable/controllers/C1336--tenant.views.crs.vouchers.invoices.index.js#L1056) | Generator entry under Invoices. Finance guide distinguishes invoice, receipt and allocation. | Direct entry and unified return match. |
| [Speed generator controller](../../references/speed-analysis/2026-10-28/readable/controllers/C1335--tenant.views.crs.vouchers.invoices.generateTransportationModal.js#L67) and [close controller](../../references/speed-analysis/2026-10-28/readable/controllers/C1140--tenant.views.crs.transportation.agreements.closeAgreementModal.js#L27) | Loads due rows, sends chosen rows with no invoice number, reconciles results by row identity. Close sends an end date. The captured client displays local timestamps and names several invoicing rules, without exposing the server’s selected policy. | Due and generation contract missing. Sigma closes with `IsClosed` and no saved effective closing date in its current close input. |
| [Pinned Odoo invoice guide](../../references/odoo-rental/2026-11-02/originals/content/applications/finance/accounting/customer_invoices.rst#L168) | Supports draft and post as a candidate financial design. | Secondary reference only. Speed posting behavior remains unverified. |

Follow Sigma UI04/06/07/13/19/22/26 for the routed batch-selection and action surface, use the existing financial-document shape for the issued invoice, and apply BE8/9/15/18 for source validation, settlement and accounting. Equipment due-generation is a scoped reference for transport, request bounds and row outcomes. Its billing rules do not define Transportation billing. The [source review](TRANSPORTATION_INVOICE_FEATURE_REVIEW.md) and the [Transportation module plan](TRANSPORTATION_MODULE_MAINTENANCE_EVOLUTION_PLAN.md) record the current gaps and previously deferred finance decisions.

## 2. Existing state and impact map

| Area and source owner | Current behavior and consumers | Impact and dependency |
|---|---|---|
| Angular `Vouchers/Invoices/Invoice` menu and route registry, `Transportation/TransportationInvoice/transportationinvoice.routes.ts` | Direct Create opens the active manual editor. Detail/edit and return paths already exist. | Replace only Create's content. Preserve direct links, return query, the unified list, and permission checks. Phase 2/3/5. |
| Angular `Transportation/TransportationInvoice/components/details` and its service | A single manual save sends generic agreement ID, independently selected customer, editable start and text period. A separate old Vouchers component is unreferenced in live routes. | Replace manual creation with the batch grid. Keep appropriate history detail reads. Remove the old component and wrapper only after checking callers and source inclusion. Phase 2/3. |
| `TransportationAgreementService`, agreement and item models, branch scope registry | Source has customer, vehicle, start and monthly/per-trip rates, extra items with an amount/date, and a closed flag. Branch authorization uses vehicle and item-location edges. Those edges establish access, not the billing branch. Trip readers expose a hard-coded unbilled placeholder in the reviewed projections. | Add only the confirmed billing source facts. Update trip billing indicators only if a persisted trip-to-invoice relationship is part of the pricing policy. Phase 1/4. |
| `TransportationInvoiceController`, `TransportationInvoiceService`, DTOs, mapper and EF config | Generic single/batch writes, base currency assignment, generic Agreement FK and text period. No due query, structured period identity or per-row generation outcome. | Introduce reviewed due/generate operations with clear write ownership, source FK and protected coverage. Direct generic writers must not bypass the domain invariants. Phase 1/2/4. |
| `InvoiceAccountingService`, `InvoiceActionService`, document approval catalog and unified Invoice routes/actions | Unified list identifies Transportation by subtype and catalog knows the document. Existing approve/post eligibility and accounting dispatch lack a Transportation implementation. | Confirm creation type, source-based actions, linked accounts, journal and fiscal context. Reconcile report, export and existing settlement consumers without redesigning them. Phase 1/4/6. |
| Invoice and Transportation guide topics, EN/AR vocabulary | Existing UI guide and translations describe the current routes. | Update generation, selection scope, per-row outcomes and return instructions once the new route is live. Phase 5/6. |

### Review of overrides and forwarding methods

Compare `AddAsync/AddListAsync` with the base CRUD and real API callers. Replace manual generation and review whether the older writes can be retired or must delegate to the same invariant-protecting owner. Keep existing detail currency enrichment, list projection and update/delete settlement guards unless their callers receive equivalent behavior. Recheck duplicate mapping, generic validation and branch checks in the actual call chain before any simplification. Check references for the old Vouchers generator and wrapper before deleting either.

## 3. Gap decisions, options and unresolved rules

| Area | Keep / Extend / Refactor / Replace / Create / Remove | Proposed decision and evidence |
|---|---|---|
| Invoice entry, view and existing financial owners | Keep | One unified listing and immediate Create entry. Reuse current authorization, currency, tax, accounting, journal and settlement owners. |
| Registry, invoice subtype and report/settlement integration | Extend | Add data and policy for a generated Transportation invoice, keeping existing subtype-based listing and reads. |
| Legacy generic create/batch and action eligibility | Refactor | Trace real callers and converge source-owned writes and permissions. Preserve historical read and settlement protections. |
| Active manual Create dialog | Replace | Use a selectable due-period generator with row results. Upgrade detail separately for generated records. |
| Due projection, validated generation, test fixtures and audit coverage | Create | One server calculation/eligibility owner with a transaction protecting each accepted period. |
| Dead duplicate generator and obsolete write paths | Remove | Remove only after confirming no live consumer or providing the required explicit retirement path. |

| Option | Correctness and compatibility | Cost and decision |
|---|---|---|
| Add a grid over the current generic batch insert | Existing payload accepts independent fields and provides no due identity, matching or accounting guarantee. | Low UI cost, remaining business and duplicate risk. Rejected. |
| Dedicated generation operations on the existing Transportation invoice owner | Source-derived data and period validation, one unified list, additive schema supporting safe history reads. | Medium effort with targeted migration. Recommended technical direction. |
| Reuse the equipment or generic invoice engine as the Transportation calculator | Shared UI and finance plumbing can be reused. Equipment interval and pricing behavior is a separate contract. | Risk of importing unrelated billing rules. Reuse infrastructure and keep Transportation calculation ownership. |

| Rule | Status | Options, trade-off and decision owner |
|---|---|---|
| Due periods, cutoff and time zone | Missing | Calendar Month, Date-to-Date and Thirty Days are possible reference labels. Confirm rule precedence, advance vs post, most recent due date, first/final partial periods and the business time zone with the Transportation owner. Obtain one Speed case with a non-month-start agreement and one with a closed agreement. Stable date intervals are recommended internally where the policy is day-based. |
| Closure and effective date | Conflicting | Speed sends `endDate`; current Sigma close input does not persist it. Confirm whether closed agreements keep due periods, final-period proration, effective cutoff and recoverability for already closed records with Operations. |
| Monthly/per-trip rates and extra trips | Missing | Confirm which rate applies when both exist, actual vs scheduled trip basis, partial-period pricing, whether extra trips are separate or included and their charge-date rules. Obtain anonymized Speed invoice lines and trip evidence. |
| Billing branch, tax, currency and accounts | Missing | Current scope uses vehicle and location edges; confirm source billing branch, customer currency, exchange-date rule, tax inclusive/exclusive and account mapping with Finance and Operations. Use configured shared policies after confirmation. |
| Draft or immediate posting | Uncertain | Recommend Generate → Draft, then the configured approve/post action, as the provisional Sigma design. Immediate posting would require confirmed Speed behavior plus fiscal, tax, accounts and permissions readiness at generation. Finance decides from one generated Speed voucher and corresponding journal (or an explicit policy decision). |
| Per-row results and existing periods | Confirmed for UX, derived for safety | Speed has per-row result fields and excludes numbered rows from selection. For Sigma, propose a previously generated period return its existing identity on retry, unless an audited reissue rule explicitly releases it. Finance confirms void/reissue and draft cancellation behavior. |

Owner decisions on the open rows above have not been recorded. Collect a small anonymized reference set in one pass: agreement setup and price terms, due list, final invoice and linked journal with state immediately after Generate. Include a partial or closed agreement and one extra-trip example where applicable.

## 4. Target contracts to freeze

| Contract | Proposed shape and owning implementation |
|---|---|
| Domain and persistence | The real `TransportationAgreement` owns the billing source identity. Store structured period boundaries, source agreement, billing snapshots and a link to the invoice under the existing subtype. Persist applicable trip identities when individual trips affect invoice amounts. Check overlap and exact duplicates within the tenant and agreement under the shared write boundary. Select an index/constraint after verifying where the tenant and active-record fields live in the EF mapping. |
| Calculation | The server derives customer, authorized billing branch, currency, term, price and covered dates from confirmed sources. Reuse the shared precision, VAT and currency-rate policies. Preserve the values used by the saved invoice for later review. UI dates and totals are display values. |
| API | Proposed `GET /TransportationInvoice/Due` loads on entry, with stable paging and server cutoff supplied or derived from the frozen policy. Each row has an opaque due key, agreement number, customer label, agreement start, structured period, and nullable generated invoice identity/number. Proposed `POST /TransportationInvoice/GenerateDue` carries bounded selected keys tied to the same due context. It returns one result per requested key with invoice ID, number, status or an actionable error. Exact wire names and limits freeze in Phase 1. |
| Failure and replay | Validate access, current period, price and coverage again on write. If a record changes after preview, return a stale-row result. Transactional save reserves coverage with the invoice and, if required by policy, the journal. A row failure preserves independently committed successes. A repeated or concurrent attempt must never create a second invoice or journal for the same coverage. |
| Authorization | Enforce reviewed View/Create and financial-action permissions at the API, plus tenant and branch read/write scopes. Do not accept a client-provided branch or customer. Unauthorized requests must not reveal hidden source records, even for outcome replay. |
| UI and list | Agreement, Customer, Start Date, Period and Invoice No, plus row selection, Generate and Close. Keep initial loading, Retry, empty state and generation feedback. On paged lists state that header select-all covers the displayed page. Preserve selections across pages only within the same due context. Handle canceled requests and changed context. Preserve unified list SourceKind, and keep normal source-aware view and permitted actions. |
| Reports and integration | Recheck statement/journal visibility, invoice export and balance after posting. Verify existing receipt allocation against the posted invoice where supported. Add no new receipt, print or report path. Use direct operational reads for due rows. |

## 5. Data readiness, migration and recovery

| Check and classification | Correction or retention rule | Verification and recovery |
|---|---|---|
| Legacy records with generic Agreement FK or only free-text period. Count and financial state unverified. | Inventory missing/orphan/mismatched references and periods and group by journal, allocations, void and financial status. Preserve historical and posted documents. Require an exact, audited mapping before linking a legacy invoice to a Transportation period. | Future authorized read on verified Sigma experimental database. Reconcile counts by tenant, financial totals and allocation links. Leave ambiguous rows isolated from automatic duplicate detection or generation until reviewed; hold identifiable source periods at risk of duplicate billing for manual resolution. |
| Live source and data integrity. Write and closure gaps confirmed in source. | Inventory source dates, rates, zero-value and extra-trip rows, recorded closure, customer, currency and relevant branch. Use actual source values only. Missing end dates or invalid references require an owner correction or a visible eligibility error. | Prepare representative demo scenarios in a later authorized implementation. Preserve previous values and audit IDs for scoped repairs. No inferred audit timestamps as billing dates. |
| Additive schema and API evolution. Proposed, pending confirmed contracts. | Consider one scoped EF migration, `AddTransportationInvoiceBillingSources`, for structured coverage and any confirmed source changes. Keep the old relationship nullable for historical reads. Establish the migration baseline then deploy schema, server and Angular in that order. Disable or retire generic writes only after consumer review. | Review generated SQL, applied baseline, FK/index strategy and only the verified experimental target. Record row counts and history. Roll back by disabling the new entry/write path while preserving generated invoices and additive columns. Use existing audited finance actions for posted correction. Never drop the data to undo a deployment. |

This plan executes no database read, repair, migration or data backfill.

## 6. Dependency-ordered slices

| Order | Work item and likely files | Phase and exit criteria |
|---|---|---|
| 0 | Collect the anonymized Speed and Finance evidence. Confirm source/branch/period rules and list read-only readiness checks. Trace Angular and API callers for both existing writers. | Phases 0–1. Freeze only resolved business, state and financial contracts. |
| 1 | Implement ownership, covered periods, backed data shape and schema under `SiGma.Helpers/Models/Vouchers/TransportationInvoice.cs`, `SiGma.DataAccess/Configuration/TransportationInvoiceConfig.cs` and relevant agreement files. Add or extend DTOs in `SiGma.ViewModels/ViewModels/TransportationInvoice`. | Phase 1. Valid references and duplicate protection. Reconcilable migration and history reads. |
| 2 | Implement the due projection and selected-row generation under `SiGma.Business/Services/Transportation/Invoices` and `SiGma.ServerAPI/Controller/TransportationInvoiceController.cs`. Wire existing permission metadata and the agreed write/coverage owner. | Phases 2 and 4. Paging, validation and stable identity with per-row results. Verify retries, stale inputs, failed writes and concurrency. |
| 3 | Replace the Create UI under `src/app/modules/Transportation/TransportationInvoice`. Check the menu in `Vouchers/Invoices/Invoice`, use shared grid and loading components, add EN/AR message keys and preserve return routing. | Phases 2, 3 and 5. Generator opens directly and returns with list state. Verify select-all scope, focus, RTL, narrow layout and per-row outcomes. |
| 4 | Connect financial classification, approvals and journal posting to `InvoiceAccountingService.cs`, `InvoiceActionService.cs` and the Transportation writer as confirmed. Reconcile history, existing settlement consumers and both in-app guide topics. If immediate posting is chosen, slices 2–3 stay unpublished until this slice is complete. | Phases 4–6. Trace balanced posting, taxes, fiscal checks, approvals, void/reissue and unified visibility. |

## 7. Verification and acceptance

| Behavior | Evidence expected in implementation |
|---|---|
| Periods and prices | Scoped backend tests for month boundaries, leap year, configured cutoff, no future billing under a post policy, partial first and final periods, closed agreements, monthly/per-trip and extra-trip cases. Compare actual dates, quantities and amounts with the Speed records. |
| Source integrity and recovery | Relational tests for simultaneous generation, replay, overlapping coverage, changed terms, mixed valid/invalid rows, rollback and allowed reissue. Test tenant and branch isolation, invalid source/currency and permission changes. |
| Accounting | Assert calculated VAT and rounding, configured currency, balanced debit/credit, correct links and fiscal period, no duplicate journal, and no settlement before the permitted state. Exercise policy on/off if the confirmed workflow supports both. |
| UI | Scoped Angular coverage for opening directly, automatic loading, empty/error/Retry, checkboxes, repeated generation, generated number and row-error association, state on closing and issued invoice accessibility. Browser owner acceptance includes Arabic/English, layout, keyboard and RTL. |
| Data and performance | Verify migration history, foreign keys, historical reconciliation and exactly-once invoice counts on the approved experimental target. Measure due query count and SQL plan with a representative backlog, bounded page and batch limits, and no per-row lookup/N+1. Include only evidence-backed indexes. |

Check source diff and affected permissions, then record build, scoped tests, lint, data and runtime results separately when authorized. The earlier no-build/no-test instruction applies unless superseded by the user, and browser acceptance needs explicit authorization. Planning checks completed here: recipe drift check and source inspection only.

## 8. Implementation decision record — 2026-12-03

This record resolves the choices in section 3 for the initial operating policy and supersedes the page-only selection proposal in section 4.

| Concern | Decision and evidence |
|---|---|
| Billing period and pricing | The owner selected completed calendar months, daily proration for a partial month, and separate extra-trip charges. Use actual calendar days in the denominator. A partial month covers the eligible dates from the effective start through the effective closing date, inclusive, within a completed calendar month. Persist source dates and selected rates. Historical terms and closing dates must come from verified business records. |
| Branch | Use an explicit billing branch saved on the agreement and copy it to the invoice. The owner asked for the logical choice, and the implementation adopts a fixed branch to keep billing tied to the same organizational unit through vehicle and customer changes. Apply branch rights when assigning the branch, generating the invoice and posting. A branch change requires a defined effective date for any unbilled periods. |
| Posting | The owner selected draft generation and posting on approval. The shared accounting owner resolves the Transportation Invoice voucher type and existing Transportation Fare link. The journal uses the invoice's approved billing branch and currency. |
| Selection and replay | The target is all eligible rows in the active due result, including across pages, with the count visible before Generate. A valid selected row commits its draft and period ownership together. Results acknowledge a row after its commit. Replays return the existing authorized invoice and its status. |
| Legacy source identity | Rental and lease invalidation preserve genuine links through the persisted AgreementId. Display-number equality alone cannot establish a dependency. The new generator must link to the dedicated TransportationAgreement identity when its schema ships. |

Read-only evidence from the verified experimental database, subscription 1007, found 11 active Transportation agreements, all with a positive monthly rate, three marked closed and zero active Transportation invoices. The reviewed invoice source and dependency inventory is scoped to that subscription. The applied migration baseline ended at `20261203123000_AddTaxAdvanceInvoiceCustomerTaxRule`.

| Slice | Reconciliation |
|---|---|
| Type and routing | Added enum value 7 to the existing integral discriminator, initialized new Transportation invoices with it, and included the dedicated subtype in numeric filtering and route resolution. Current unified-list source discrimination remains the subtype. Existing enum values retain their persisted meaning. |
| Dependency scope | Rental void and lease delete/void now use the existing AgreementId guard for Transportation invoice dependencies. The removed display-number match was the source collision. |
| Accounting | Shared accounting metadata and revenue lookup recognize Transportation invoices using the configured Transportation Fare charge. The posting action that will call this path remains part of the generation rollout. |
| Persistence and generation | The next source/model change needs the fixed billing branch, effective closing date, historical terms and period ownership. Agreements without verified historical terms or closing dates remain in the readiness inventory. Existing FromDate/ToDate are candidates for invoice dates of service. A uniqueness and concurrency design must cover replays, overlapping periods and void/reissue. |
| Verification | Scoped source diff and whitespace checks completed. Added a regression case for the type label and numeric filtering. Build, tests and runtime verification remain pending under the owner's execution boundary. This first slice changes integral values and source predicates and requires no schema migration. |

## 9. Billing source implementation

| Concern | Implemented and verified |
|---|---|
| Agreement editor and close action | The editor stores the billing branch and presents the assigned branch as read-only. The Close dialog captures the effective closing date as a calendar date. The server validates the branch and date and applies the existing agreement write lock. The bilingual Transportation guide covers both fields. The shared editor dialog, branch lookup, date picker and validation owners follow UI13/16/17/19. |
| Source identity and protection | TransportationInvoice now has a foreign key to TransportationAgreement. Agreement changes that would rewrite the customer, start date or rates of linked invoices fail. Close also fails when the date precedes a linked billed period. The dependency check is tenant-scoped and sees invoices across the tenant's branches. This source contract supports the future generation transaction under the same agreement lock. |
| Schema | Applied the reviewed SQL matching `20261203130000_AddTransportationBillingSource` on verified hosted Sigma development. The baseline was `20261203123000_AddTaxAdvanceInvoiceCustomerTaxRule`. Verified the EF history entry, three nullable columns, two enabled indexes and two trusted foreign keys. The exact scoped DDL and history insert ran in one transaction. The designer model and snapshot match. |
| Existing agreements | The owner approved using experimental rates or removing old entries. Retained the recorded monthly rates and assigned billing branch 2 once to the six open agreements with a verified active vehicle branch in the same tenant (IDs 3, 5, 7, 9, 18 and 25). The other two open agreements lack a verified vehicle branch. The three closed agreements lack an effective closing date. The source count stayed at 11. |
| Due periods | Added the read-only Transportation invoice due endpoint behind View permission and the billing branch transaction scope. It enumerates completed calendar months from agreement start, clips the first and final periods to effective dates, and checks coverage without returning another branch's invoice identifiers. A scoped SQL inventory found 69 candidate calendar periods for the six prepared agreements before runtime eligibility checks. |
| Acceptance | Reviewed the scoped Angular and .NET changes, checked both XML resource files and verified the migration in SQL. Build, lint, application tests and browser acceptance remain pending. |

## 10. Generation and posting implementation

| Concern | Implementation and verification |
|---|---|
| Entry and selection | The unified Invoice Type menu leads to the routed Transportation generator. The shared data table displays the eligible periods, excludes billed rows from selection and supports selecting eligible rows across pages. The batch returns per-period outcomes. Close returns to the unified invoice list with its query state. |
| Pricing and history | Monthly fare is prorated by eligible days divided by calendar days. Dated extra trips have separate identified charge snapshots. The bill uses the customer's configured currency and tax treatment with the shared VAT policy. A billing verification date defines the earliest usable rate date. Once verified, the standard agreement editor protects dates, customer and rates pending a separate effective-dated amendment flow. Assigning a branch to an existing unverified agreement establishes terms from the assignment date or later agreement start. Existing closed agreements without verified dates remain ineligible. |
| Draft safety | Each selected row is revalidated and committed under the shared TransportationAgreement write lock. Successful repeats return the existing visible invoice. The immutable snapshot is retained on the draft. Billable extra trips cannot be inserted, edited or removed inside an active billed period. Manual invoice creation is retired. |
| Posting | Approve in the unified list calls the Transportation controller with View and ManageApproval prerequisites. The backend enforces the document approval gate and writable branch, then posts through existing Transportation Fare, VAT and customer-control accounting. Generated invoice details show the monthly fare, extra trips, tax and total. |
| Development data | Applied `20261203133000_AddTransportationInvoiceDraftSnapshot` on the verified development database. Confirmed the EF history, SQL date and snapshot columns, and six reviewed agreement verification dates scoped to subscription 1007 and branch 2. Retained the existing demo rates as authorized. No dated or priced trip was fabricated. |
| Evidence | Reviewed the backend and frontend diffs. Parsed the changed Angular source and templates and validated resource XML. Full build, application tests, browser acceptance, actual draft generation and financial posting remain unexecuted. The draft generation acceptance should include a failed second row after a successful first row, a lost response replay, a partial month, invoice selection across pages, and the configured approval workflow. |
