# Rental generation transport and grouping contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

Owner authorizes implementation2026-10-12. This handoff freezes the independent UI/API/grouping/persistence boundary below. Period pricing/timing is a separate root-owned gate pending the owner's response; no generation may use placeholder pricing. Historical plan remains recorded; selected OptionB is authorized. Fines/Darb/Salik deferred. No builds/tests/lint/database/browser/migrations/commits.

### Lookup recovery — 2026-11-28

| Concern | Reference | Decision |
|---|---|---|
| Customer and optional sales person | UI2 / UI22 and the shared reference lookup status/bindings | Handle Customer and Staff results independently. Customer is required for the screen's lookup readiness. A failed or unauthorized sales person lookup cannot block a search with the customer choices. Keep successful options and retry failed sources only. Identify each failed selector and its available HTTP status. |

The experimental error log contained no matching lookup 5xx event in the
previous day. The live response behind the user's report remains unconfirmed.

The scoped HTTP fixtures reproduce the old error behavior and verify optional
Staff failure with successful Customer choices, candidate search, targeted
retry and denied Staff access. All ten scoped invoice and rental tests and
changed-file ESLint passed. Authenticated visual verification remains pending.

The owner also requested removal of the summary cards above the generation
table. The rental generation template no longer renders that summary region,
and its dedicated SummaryCards import and computed model were removed. The
Staff controller now declares its `/Staff` route explicitly so the inherited
`GetSelect` endpoint is addressable by the existing frontend service.

Canonical closure: Master4/5; UI1/3/4/6/10/13/14/19/22/23/28; BE2/5/8/9/14/15/18; phase01/02/03/05/06 after recipe-Check(all8current). Shape: source-based financial generation workspace with shared Job list shell/FilterPanel/DataTable selection, SummaryCards, and fixed shared footer, not copied legacy ms-lib. Backend financial aggregate pattern3 uses focused service behind existing IInvoiceService facade and InvoiceController; existing routes/callers retained. Shared DataTable has showSelection/selection/selectionChange/selectionDisabled; use actual public declarations. Dedicated /Invoice/rental/create generation route; saved detail/edit routes preserved.

## Public transport

- GET Invoice/RentalCandidates takes ListSmBase with filters: asOfDate(required valid calendar date), customerType(optional PartnerType Individual0/Company1), customerId, salesPersonId, masterAgreementNo(actual RentalMasterAgreement.No), agreementNo, agreementType(RentalAgreementType0/1/2), mergeType(CustomerRule0/Manual1). Manual requires customerId, error rather than silent empty. Standard Results<RentalInvoiceCandidateVM> paging and count. Complete eligibility source is bounded, explicit failure if too many sources; no silent truncation.
- Candidate: key(string stable agreement+period identity), agreementId(int), agreementNo, customerId, customer, projectId?, project, branchId?, plateNo, rate(decimal actual rent rate), rateUnit, startDate, fromDate, toDate(datetime source boundaries), invoicingRule(string), period(string), amount/tax/totalAmount(decimal server snapshot), suggestedGroupKey(string), mergeReason(string translation key), sourceFingerprint(string raw source/policy fingerprint). Column order: Agreement, Customer, Project, Plate, Rate, StartDate, InvoicingRule, Period; optional proposed group column. Identity/action selection fields only in addition. SourceKey transports dates unchanged, never client date conversion.
- POST Invoice/PreviewRental: RentalInvoiceGenerationVM {asOfDate,mergeType,customerId?,items:[{agreementId,fromDate,toDate,groupKey?}],previewFingerprint?}. Client sends identities and optional manual group, no rates/amount/tax. Preview Result<RentalInvoicePreviewVM> {groups:[{key,customerId,customer,branchId?,amount,tax,totalAmount,items:Candidate[]}],sourceCount,invoiceCount,moneyDecimalPlaces,previewFingerprint}. Preview hash deterministic includes repriced sources and group policy. Manual nullgroup defaults separate. CustomerRule ignores/rejects arbitrary manualgroup assignment.
- POST Invoice/GenerateRental same request plus required previewFingerprint; re-resolve and recompute same preview in write lock, reject stale fingerprint. Result<RentalInvoiceGenerationResultVM> {invoiceIds:int[],invoiceNumbers:string[],generatedCount:int}; global success toast, inline errors. Atomic all-or-none.

Internal IRentalInvoiceSourceService.ReadAsync(DateTime asOfDate,IReadOnlyCollection<int>? agreementIds,IReadOnlyDictionary<string,string>? filters,CancellationToken) returns Result<List<RentalInvoiceCandidateVM>>. Root owns real source/pricing implementation; focused grouping service consumes it for candidate/preview/generate, never duplicates pricing. Can read all eligibility bounded1000agreements; selection<=500perioditems. Saved preferences sameCustomer+actualProject only; null policy/project leaves peragreement group. Compatibility includes tenant from repository, customer, source branch; base-currency accounting retained, no fake multi-currency. Manual can combine projects in samecustomer/branch but not customers/branches. Every source line keeps project.

## Persisted sources and lifecycle

Invoice.RentalItems List<RentalInvoiceItem> additive defaultempty. RentalInvoiceItem: InvoiceId/nav, RentalAgreementId/nav, AgreementNo(snapshot), PlateNo(snapshot), ProjectId?/nav, BranchId?, FromDate/ToDate, Rate/RateUnit, InvoicingRule, Amount, TaxPercent, Tax; TotalAmount=>Amount+Tax if needed map only. Each named model own file. EntityBase tenant/audit inherited; no client tenant. Restrict FK deletes. Unique pertenant agreement+from+to filtered IsDeleted0; overlap rechecked in lock. Owner decision of 16 December 2026 supersedes the prior reservation rule. Eligible rental void releases periods and charges for one live replacement. Preserve history and the flagged journal without a reversing entry. Unapproval alone keeps the reservation. Legacy header-only invoices block duplicate source generation until explicitly reconciled; no fabricated backfill. Header AgreementNo/PlateNo/Rate/ProjectId populated only if one distinct compatible value, otherwise null/zero; all sources in items.

Generate serializes under Agreement/RentalAgreement owner lock and InvoiceBase owner lock, revalidation before mutation, correct accounting/period preflight then atomic document/items/JV saves. All generated savedsource invoices edited via source workflow; generic Core Edit blocked while RentalItems exist. Delete must retain locks and remove children safely; generatedposted documents remain deletion-blocked by action hints and service. Grouped read/detail/print and list agreement/vehicle/project/master filters consume actual source links; legacy header fallback preserved. Saved View/Print displays every source row; no new Add/Update client totals. Migration required: owner-run Add-Migration RentalInvoiceSourcePeriods; never create migrations/snapshot.

## Integration ownership

- Root: contract, real source/pricing, InvoiceService compatibility/update/delete/filter/read wiring, action hints, user guide, final reconciliation.
- Backend worker: DTOs/interfaces(source interface included), focused grouping/generation service, Invoice model new source navigation, RentalInvoiceItem/config, InvoiceController/IInvoiceService delegations if coordinated; translations backend only. No root service/pricing edits.
- Frontend worker: generation models/service/component, RentalCreate route, vocab generation keys and saved Core source table/model. No root guide/list edits.

Conformance: filter keys actual source relationships; grid DTO contract above; one server preview owns financial totals; existing accounting owner handles JV; shared UI chrome/controls/feedback/cancellation. Root reconciles producer/consumer actual symbols and complete scoped diff before handoff. Owner runtime and migration remain pending.

## Owner timing decision and source interval clarification — 2026-10-12

Owner explicitly confirmed that invoice timing follows the saved customer's InvoicingType: Advance becomes due when a source period starts; Post becomes due when it finishes. This is invoice issuance, not receipt creation or payment allocation. Missing customer timing/rule is configuration feedback, not an invented Advance default. Legacy ambiguous InvoicingRule values are not inferred as timing.

Rental source intervals are half-open [FromDate, ToDate), matching existing RentalAgreement/TariffCalculate day-duration ownership. Adjacent periods share the exact boundary and do not overlap. Overlap guard therefore uses existing.FromDate < incoming.ToDate && existing.ToDate > incoming.FromDate. BE8's inclusive accounting-year example applies to inclusive fiscal date ranges; it does not change a rental return boundary. No AddTicks(-1) or client datetime conversion.

Existing Agreement.Invoiced semantics retained as 'has an invoice': mark on first saved source invoice to preserve existing contract edit/lifecycle locks. Candidate reads with saved source rows continue to discover remaining unconsumed periods even when that flag is true. RentalAgreement participating update/delete/void/unclose/delivery/salesperson writers now use Agreement → RentalAgreement locks; legacy rental generation takes the same outer locks and refuses any agreement already consumed by RentalInvoiceItem. No legacy backfill.

Period amount allocation remains separately pending the explicit owner response: proposed saved contract recurring charges and discount by period days, nonrecurring charges once in first period; no current-tariff repricing, no double-discount/re-tax of saved TotalCharges. This financial gate must close before source pricing or the feature can be reported implemented.

### Financial allocation approved — owner response 2026-10-12

Owner explicitly answered: “نعم، مع الحفاظ على إجمالي العقد”. This supersedes the pending allocation gate above. Root implements real source provider; temporary fail-closed pending-pricing response removed. Recurring selected charges with /Day,/Week,/Month and contractual Mileage with AllowedPerDay are allocated by the exact interval duration in days; other charges once in first period. Rate display retains saved rent rate/unit. Total allocation conserves saved eligible charge amounts and their eligible discount, without using already-taxed TotalCharges, receipts or deposits. Deferred fines/tolls keep their proportional discount share outside this generation scope. Toward-zero shares plus longest-period remainder keep tiny-period allocations nonnegative and conserve the rounded total. A discount distribution causing a negative period fails for contract review; no silent discount shifting.

Period construction is the minimal source-supported reviewer decision: DateToDate anchored to agreement Daily/Weekly/Monthly type and original start (AddMonths from original anchor preserves end-of-month anniversary); CalendarMonth at month boundaries; ThirtyDays every30days; final boundary actual saved return. Unsupported legacy rule values and missing timing/rule produce configuration feedback. AsOfDate is calendar-based, with Advance period start date <= cutoff, Post period end date <= cutoff. Bound1000agreements/10000periods and selected500 sources; explicit failures, never truncation.

VAT follows BE15 D4-4 per rate on the final document, then saved line allocation. Contract net charges/discount remain exact; tax-rounding across different documents can differ from the agreement's single estimated tax. No compensating tax amount or receipt deduction is invented. Saved contract tax must pass ITaxPolicyService against the configured rate; a conflicting later tax setting requires review instead of silent repricing. Invalid negative shared VAT allocation is rejected before mutation (tiny-line rounding limitation recorded in final reconciliation).

### Final arithmetic and source reconciliation

The earlier conservative negative-period failure and tiny-tax limitation above are superseded by the reviewed correction: day-weighted discounts are capped by each period's gross capacity and their remainder is redistributed by days over periods with remaining capacity until the exact eligible discount is allocated. Valid contracts with large first-period fees no longer fail or create negative periods. Shared VatPolicy repairs only exceptional all-positive-source negative tax remainders using toward-zero non-remainder shares and the exact largest-line balance; normal allocations and document VAT stay unchanged. This verified reusable rule was promoted into BE15 and the screen-refactor skill, and all8 derivative packets regenerated and semantically reviewed; recipe-Check passes.

Loaded source navigation ownership/liveness is validated before output, not merely root query scope. Consumed history read is explicitly bounded to10001 and fails above10000; no silent history truncation. This workflow supports only the current base currency; a configured different customer billing currency fails with translated feedback rather than inventing conversion. Both base and customer currency identities join the source hash, including same-precision currency changes. Tax mismatch has a dedicated translated review message. Actual shared table selection input is `selectable`; the earlier `showSelection` prose is corrected by declaration verification. Preview source details also display server amounts/tax/total, alongside the screenshot candidate columns. Full final evidence is in RENTAL_INVOICE_GENERATION_FINAL_RECONCILIATION.md.

### Final numeric boundary correction

Source review additionally found that valid decimal(18,2) amounts can overflow intermediate tax-share/eligible-discount multiplication. Ordinary multiplication-first arithmetic remains unchanged; only overflow uses the ratio first. Preview checks the group's amount storage bound before tax calculation/allocation and rejects oversized financial totals before mutation. Shared VAT guidance and derivative packets were refreshed again; all eight recipe checks pass. No new pricing, tax-rate or document-total decision is introduced. The implementation is source-complete; schema/compiler/runtime/visual acceptance remains owner-pending.

### Owner layout correction — compact filters and last-row actions

2026-10-12 owner asks to reduce the filter card's occupied space and raise buttons to the last filter row. Scope is the Rental generation workspace from this handoff. Frozen presentation decision: preserve the seven visible filters in the existing four-track responsive grid; move the existing merge-mode group into the shared toolbar's logical-start projection opposite mandatory Reset/Search. Retain the fieldset's accessible translated legend, visually hidden to remove redundant heading height; original radio captions remain visible. This removes the separate full-width choice row and redundant action-only row without shrinking34px control hit areas or reserved validation feedback. Shared FilterPanel owns projection/wrapping and RTL; no feature CSS, form/payload/API/accounting changes.

Pre-edit conformance: UI4 shared FilterPanel template owns toolbar-start and actions, Job list consumes the canonical form; current Rental full-width fieldset adds one grid row before an independent toolbar. Existing inlineActions reserves an auto column for the entire main grid and caption mode top-aligns it, so it is not the correct last-row arrangement for seven validated fields. Extend the existing toolbar-start with one reusable attribute projection rather than duplicate Reset/actions or private grid CSS. Default-empty projection preserves existing consumers, including advanced/inline filters; below720px use current toolbar stack and radio wrapping. Review this decision against final markup/styles and update UI4/skill/guide before handoff. No new API freeze is needed.

Owner follow-up explicitly reduces vertical spacing between search boxes. Shared numeric rowGap keeps7px by default; Rental selects3px for field rows. Label/control spacing, reserved validation and34px controls remain. Implemented shared projection plus density input match UI4 and updated bilingual guide; source parser/diff reconciliation clean. Runtime/visual acceptance remains pending.

Further owner correction: “قلل المسافة كمان”. Rental field-row gap is reduced from3px to1px through the same public rowGap input. This supersedes only the previous consumer spacing value; shared default7px and all labels/validation/control sizes remain. No new shared capability or business change.

Owner requests Back in the title. Frozen UI-only decision: use FeatureTitle's existing feature-title-leading projection and shared sigma-secondary-button/sigma-icon-button, as the approved Job routed editor does. The translated general.back accessible label/title and bi-arrow-left glyph reuse existing owners. Rental button invokes existing close() to /Invoice with retained return query parameters; existing canDeactivate guard owns unsaved-selection/form confirmation. Disable while busy. No new route/navigation handler, API, shared capability or financial effect.

### Owner creation-workspace paging correction

Owner says pagination is unnecessary inside invoice creation. Frozen continuation: Rental source search displays one complete bounded result in a nonlazy, nonpaginated shared DataTable, alongside existing unpaged group/source/result grids. Request only Filters via existing toFilterParams; ListSmBase.PageNo/PageSize are nullable with no defaults, and RentalInvoiceGenerationService already returns all authoritative sources when omitted. Backend paging support remains for other callers. No all-pages loop, artificial huge pageSize, hidden first-page truncation or new endpoint. Existing1000agreement/10000period source bounds and500selected-period bound remain explicit. Remove feature paging state/events/imports, simplify selection to the returned full set and translate select-all without page wording. Existing filters, cancellation, preview fingerprint/manual grouping, source pricing and transaction remain.

Pre-edit evidence: UI2 toFilterParams unpaged contract and UI6 public lazy/paginator/selection inputs; actual shared DataTable and installed PrimeNG table render all supplied rows when paginator=false. Existing source/service read inspected. This is a deliberate workflow exception to ordinary list paging under the owner's instruction; the invoice hub continues to use server paging. Reconcile request/model/service/template/selection/guide together; source-only verification and visual/performance acceptance pending.

### Owner title/filter separation correction

Owner asks for slightly less space between the title and filter cards. Frozen presentation-only decision: reduce FeatureTitle's default host bottom margin16→8px through its existing shared owner under the standing general-presentation rule. Preserve top/inline8px, card padding/min-height, parent panel gap, filters and business behavior. Rental and approved Workshop Job list both use sigma-list-header containing this same component followed by form[appFilterPanel]; current margin supplies the redundant8px. Dedicated report-shell margin overrides remain governed by UI20, not replaced by this default change. UI3 owns the revised value; no feature override or new input. Source conformance and guide review required; visual acceptance pending.

| Concern | Book | Reference / shared owner | Target evidence |
|---|---|---|---|
| Title-to-filter spacing | UI1/3/4, Master5 | Workshop/Job/components/list/list.component.html; shared FeatureTitle :host; shared FilterPanel margin | Rental identical shell, title margin-bottom16→8; filter margin-top0 and panel gap0.45rem preserved |

### Owner continuation — actionable rental source validation, 2026-10-13

Status: Frozen. Owner verification pending: yes. Owner says “تمام عدلها” after requesting the cause of RentalInvoiceSourceInvalid. Scope: replace ambiguous feedback from RentalInvoiceSourceService.ReadAsync with the trusted agreement number (saved record ID when the number is empty), the exact existing failing rule, and the saved charge item ID where applicable. Existing customer billing/currency/tax review messages also receive agreement context. Keep the same predicates, validation ordering, first-invalid-contract failure, result envelope, endpoints, financial calculation, source selection and ownership checks. Do not skip invalid agreements, repair stored values or expose related record names from invalid references. Generic internal generation fallbacks remain outside this focused source diagnostic change.

| Concern | Book | Reference / shared owner | Frozen target |
|---|---|---|---|
| Localized validation | BE5 | GeneralMessage bilingual resources; existing RentalInvoiceSourceService IStringLocalizer | Format existing typed Result messages with localized reason and agreement/charge context; no new private Fail helper or response DTO |
| API error presentation | UI22 | errorInterceptor / ApiErrorDialogService; Rental source consumer | Existing response message reaches the current single error owner; no duplicate UI notification |
| User recovery | Master7 | invoice-guide.ts / existing /UserGuide/invoice | Explain identifying and correcting the saved agreement, then repeating Search |

Small sequential change below the delegation gate. Source-only reconciliation, bilingual key/placeholder parity and full scoped source/diff review required. No schema change or migration; build/runtime/database/browser acceptance remains with the owner. All eight recipe drift checks are OK before implementation.

Final consumer evidence clarification: the Rental workflow already selects UI22's inline exception. RentalGenerationService sends X-Skip-Error-Interceptor, and RentalGenerationComponent.bindQueries/previewSelected display Result.message or apiErrorMessage in its existing state-message region. The earlier error-presentation reference row describes the shared owner and no-duplicate rule; this target uses the explicit inline owner, not a global dialog. No consumer change is needed for the detailed server message.
