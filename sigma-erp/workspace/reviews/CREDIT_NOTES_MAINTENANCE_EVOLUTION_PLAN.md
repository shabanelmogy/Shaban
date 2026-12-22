# Credit Notes maintenance and evolution plan

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Date | 2026-11-24 |
| Scope | Tier M. Existing Credit Notes screen, its direct API and financial readers |
| Mode | Source review and discussion plan, PLAN-00 |

## Outcome and sources

Complete the list, reading and outputs around the three existing credit paths. Retain the frozen calculation and source-document contracts. Screenshots 1–9 are evidence of visible fields, actions and outputs. Labels inside the images do not authorize any operation.

- Sigma shape UI08 Financial Document with a shared routed editor and paged list. BE15 Pattern 3 owns the document. A distinct report view uses UI07/BE17. The current lazy route is `pages/routing.ts:1376` → `creditnote.routes.ts`. Preserve `/CreditNote`, `create?type=0|1|2`, and `details/:id`, including dirty-exit handling.
- Speed explanation, 2026-10-27, guide §11 on invoicing and finance. Original S231, *How to define the Credit Note Number*, locates numbering in administration settings. Keep Sigma's server-owned number.
- Speed code, 2026-10-28, Vouchers → Credit Notes, `18-vouchers/screens/02-credit-notes.md`, R0321 `tenant.crs_creditNotes`. C1263:317–337 opens three editors, :458–524 passes filters to report viewers, :527–579 covers delete/void/list, :853–962 covers approval/allocation/journal. C1260:165 and :540 cover allocation entry and save, C1261:755 tax preview, C1262:220–251 source rate and save. These are client declarations. Reference-only bulk creation, standalone allocations, rejection and outbound messaging need a separate scope decision.
- Complementary Odoo 19, local collection 2026-11-02, pinned `0cc05c25b7614d4d448982fa7d12754ce6462c88`, `customer_invoices/credit_notes.rst`. The sections *Issue a customer credit note* and *Journal entries* clarify partial invoice correction, standalone credit and separate payment for cash refunds. Sigma owns posting, void, numbering and tax output.
- Frozen inputs: [note currencies and sources](CURRENCY_NOTES_SELECTION_CONTRACT_FREEZE.md), [journal reads](CURRENCY_JOURNAL_READS_CONTRACT_FREEZE.md), [Tax Collection](TAX_COLLECTION_REPORT_CONTRACT_FREEZE.md), [journal source links](Accounts/JOURNAL_STATUS_SOURCE_DOMAIN_API_CONTRACT_FREEZE.md) and the equipment evidence indexed in [Equipment Rental current state](EQUIPMENT_RENTAL_CURRENT_STATE.md). No standalone Credit Notes current-state or plan was found by filename. Historical F3/F8 findings about generic revenue and missing VAT reversal are superseded by the current allocation-only journal builder. BE15's later owner instruction supersedes the reversing-journal recommendation for Void in the historical decision sheet.

## Screenshot coverage and gaps

| Images | Visible evidence | Sigma source coverage and proposed work |
|---|---|---|
| 1 | Number, type, agreement number, date range, customer, branch, Voided Only. Search, Report, Tax Report and Excel. Grid includes customer code, description and amount. | Partial. Number/type/customer/branch exist. Date reads and filters the record's `createdAt` although `CreditNoteDate` is available. Agreement/date-range/void filters and several grid columns are absent. Frontend pages only loaded rows and ignores the count returned by the inherited backend reader. Add server paging, exact list values and whole-result Excel. Confirm the two report forms. The sample date range demonstrates period filtering and leaves the default unspecified. |
| 2 | View, Print, Edit, UnApprove, Delete, Void, Journal. | Partial. View uses the ID link, and detail has print/edit/delete. The list exposes the shared approval-status dialog. The API exposes approval/void transitions and journal read. Establish state and permission eligibility for menu entries. |
| 3 | Read-only header, reason/notes, allocation detail, allocated total in words, documents. | Partial. Header and balances exist. The allocation grid lacks visible voucher date/description/row notes. Number, date, description and notes already exist in allocation read types. Plan source-detail display, a clear due definition, amount in words on print where required, and attachment ownership. |
| 4 | Journal lines for original accounts and debit/credit totals. | Partial. Existing journal endpoint and shared UI owner are available. Credit Notes has no Angular journal consumer. Match persisted lines and totals. Use the sample allocation of 52.50 as a regression fixture with a suitable source invoice. |
| 5 | Three create types. | Matched. Keep the three typed routes and permissions. Group entry choices in the shared menu where the pattern supports it. |
| 6–7 | Invoice allocation grid, prior/current allocation, due, row notes, total, attachments. Speed shows two negative due values. | Partial. Sigma excludes non-positive due from its candidate read and protects source and target capacity. Preserve positive eligibility. Review the distinction between posted settlement and reserved draft capacity. Negative source balances, if required, are diagnostic rows with a separate meaning. |
| 8 | On Account account, vehicle/job, description, amount, VAT/gross, Add Row, Import Rows and attachments. | Partial. Core line entry and server VAT exist. Import and attachments lack UI. Incomplete values should render blank or zero per field meaning. The reference shows `NaN` for an incomplete row. |
| 9 | Invoice and delivery note, source rate, hours, amounts, VAT, totals and attachments. | Core matched. Retain Sigma's exact invoice/delivery relationship and original unit (hour/day/week/month), rate, currency and remaining capacity. Extend selection feedback and attachments if agreed. |

## Inventory and impact map

| Owner / evidence | Current behavior and impact | Proposal |
|---|---|---|
| Angular CreditNote list, models and service. `CreditNoteController.GetListAsync`, `CreditNoteListVM`, `CreditNoteProfiler`, shared `GetManyWithNavigationsAsync`, `ReviewedListFields` | Audit date and local generic status filters. Backend pages and counts. Angular pages loaded results. List DTO brings nested details and agreement information. Branch/customer lookups subscribe to reference-cache refresh and access changes. | Refactor the list/query/projection with matching filters and count. Verify consumers before removing payload fields. Keep lookup, route and access owners. |
| CreditNote details template/service. `CreditNoteService.Currency.cs`, `CreditNoteConfig` and Add/Update/Detail DTOs | Save creates an unapproved note with its generated draft journal. Update keeps the same owned journal and uses existing currency/period/settlement guards. `canEdit` gates details. Print exists. Documents are passed through from detail. No upload UI is wired. | Keep write and currency contracts. Extend read-only presentation, verified private attachment lifecycle and approval actions. |
| `CreditNoteService.cs:337,623,766`, `JournalVoucherResolver`, Receipt allocation readers | `GetInvoices` materializes eligible customer invoices and sums allocations by invoice journal. Save checks target-line reservations and approval checks ledger-effective allocations. Counter Receivable is base-currency only and already debits original invoice revenue/output VAT proportionally and credits A/R. Receipt links can lock notes. | Keep accounting. Refactor only the source query/eligibility and explicit calculation display where verified. Reconcile reservation vs ledger-effective amounts and avoid loading all sources when volume warrants paging. |
| `CreditNoteService.DeliverySources.cs` and equipment invoice finance reader | Posted eligible equipment invoice and its exact delivery note supply rate, original billing unit, remaining quantity/amount/VAT, and currency. Live draft and posted credit can reserve source capacity. Last part consumes residual saved net and VAT. Existing scoped search rejects excessive result sets. | Keep the frozen checks, current bounds and transaction lock. Credit is a financial effect. No stock, delivery or hours changes are proposed. |
| `ToggleApprovalCoreAsync`, `ToggleVoidCoreAsync`, `RemoveCoreAsync` and `HasActiveAllocationsAsync` | Approval posts. Unapproval/void guard related allocations, receipts and the fiscal period. The allocation predicate includes the credit's own rows via its journal detail, so a Counter Receivable note can be blocked before the void cleanup branch. Where void removes allocations, the restore branch checks delivery eligibility and flips status but does not reconstruct those allocations. | Refactor the transition after choosing the treatment of own vs external links and restore semantics. Keep posted history and flag-only void per BE15. Require explicit action identity and a transactional result. |
| Journal endpoint, reviewed permission and branch-operation metadata, shared `DocumentJournal` | Existing `GetVoucherDetails/{id}` returns shared journal rows. Journal status links resolve to the owning note route. Existing permission prerequisite includes Credit Note View. | Extend the shared journal UI around the existing read. Verify draft/void visibility, permission, tenant and branch. |
| `SalesReportsService.TaxCollection.cs`, `SalesReportsService.TaxReturnSources.cs` | Tax Collection reads eligible posted credits, shows saved tax as a negative amount, and returns a blank exception for allocation-only notes without trusted saved VAT attribution. An original VAT journal line does not establish a saved report component by tax rate. Receivable/receipt/equipment readers can change if allocation or state semantics change. | Reuse reporting ownership and preserve the documented exception until a shared attribution rule is approved. |
| `CreditNoteSettings`, tax/link-account policy, working branch, `UserGuide/content/note-documents-topics.ts` | Settings expose reason/reason-notes flags. No consumption of these flags was found in the inspected note editor/writer. Current reason uses a typed enum. The bilingual guide documents all three paths. | Confirm mandatory reasons/settings, reuse existing financial owners and extend the guide when work is implemented. |

## Proposed list contract

The filter header uses the UI4 shared FilterPanel with the Workshop Job list as
its reference. The main row contains Credit Note No, Type and Date Range. The
More filters disclosure opens the second row with Agreement No, Customer,
Branch and Voided Only. The two number fields each use one track. Date Range,
Customer and Branch each span two tracks at desktop widths. Voided Only uses
the native checkbox and label arrangement prescribed by UI4 topic 04/03.
The list and authorized filter options start in parallel. The shared breakpoints
wrap the fields on narrower screens.

| Column or action input | Angular projection | Backend ListVM | Evidence / decision |
|---|---|---|---|
| Number, type, document date | `creditNoteNo`, `type`, `creditNoteDate` | `CreditNoteNo`, `Type`, `CreditNoteDate` | Map server-owned `No`. Display document date. |
| Customer, code, branch | `customer`, `customerCode`, `branch` | `Customer`, `CustomerCode`, `Branch` | Match the actual customer. Keep contact separate. |
| Description | `description` | `Description` | Proposed header Notes. Confirm business meaning. |
| Gross amount and currency | `amount`, `currencyCode`, `moneyDecimalPlaces` | `Amount`, `CurrencyCode`, `MoneyDecimalPlaces` | Exact text. Saved active line gross for On Account/Delivery, saved allocation total for Counter Receivable. No mixed-currency total. |
| Identity and actions | `id`, `approvalStatus`, `isVoided`, server eligibility | `Id`, `ApprovalStatus`, `IsVoided`, server eligibility | Name eligible actions in the frozen transition contract. |

Proposed filters: note number, type including enum zero, agreement number, inclusive document-date range, customer, permitted branch, Voided Only. Use half-open date bounds in the query. Keep the working branch as the starting selection. Propose stable ordering by credit date then ID, descending, with backend count and paging. List and Excel share authorized scope, filters and ordering. Use the displayed note number as a detail link. Keep the applied search on return from the editor.

## Open decisions and options

| Decision | Status | Recommended direction and consequence | Required input |
|---|---|---|---|
| Own allocations vs external allocations on Void/Unapprove | Missing | Keep external settlement and closed periods as blockers. Consider releasing or reverting the note's own allocation atomically with the approved action, preserving audit history. Keeping all dependent notes blocked is safer but leaves the correction workflow unresolved. | Finance/owner to distinguish own reservations and active settlement, external receipts, and whether unapproval returns to a reserved draft. |
| Restore of a voided note | Missing | Recommend final posted Void. If Restore is needed, require explicit eligibility and rebuild every relevant reservation/settlement atomically. The current status flip leaves allocation reconstruction unspecified. | Owner to select final void or an explicit audited restore workflow. |
| List defaults and labels | Uncertain | Use header Notes as description and header agreement for the filter initially. Matching agreements on underlying invoices changes the result scope. Date and status defaults affect day-one results. | Owner to agree meaning, default period and normal inclusion/exclusion of voided rows. |
| Report and Tax Report | Uncertain | Provide full-result Excel and keep existing single-note print. Reuse Tax Collection's financial definition for a Credit Notes tax output. Add a distinct printable management report if the owner needs it. Keep the allocation-only tax exception unless a reliable per-rate contract is accepted. | Owner to confirm report columns and filter behavior. Finance to approve any new tax attribution. |
| Attachments, import and reason settings | Missing | Use the shared private document lifecycle. Stage On Account import with a typed template, per-row validation and preview before Save if needed. Keep calculation server-owned. | Owner to prioritize and confirm file lifecycle, import format and required reasons/notes. |
| Existing accounting and equipment semantics | Confirmed | Keep proportional invoice reversal, base-only allocation, original-source pricing and VAT, and the draft-on-Save flow. | Frozen contracts and current source govern. |

## Implementation sequence after discussion

1. Phase 1. Freeze the list/filter/export, detail/write, action-state, authorization and route contracts that each slice consumes. Resolve open decisions by slice. Retain existing API routes until consumer review justifies changing them.
2. Phase 2. Build the minimal list projection, document-date/other filters, server paging/count and shared grid. Wire Excel to all applied matches. Verify authorization parity and exact currency display.
3. Phases 3 and 5. Improve read-only detail and source rows, wire the shared journal dialog, and add private attachments if agreed. Bind to the existing request cancellation and loader owners. Treat invoices, delivery sources, journal, tax/account policy and conversion previews as scoped reads and keep reference-owner lookup lifetimes. Preserve editor routes and in-flight permission/context handling.
4. Phase 4. Implement only agreed financial actions with explicit state checks, confirmations and appropriate reason, period, branch and settlement guards under the existing writer lock. Reconcile receipt and equipment consumers. Extend the existing source-owned accounting service.
5. Phases 2/5. Add report actions and import only as agreed. Reuse shared report/print/export and CSV facilities where the contracts match.
6. Phase 6. Compare source and scoped diffs with screenshots, list/DTO fields, canonical patterns and frozen rules. Update the existing Credit Notes user guide in Arabic and English.

## Migration, speed and verification

### View, create, edit and delete performance

The owner authorized equivalent performance changes across the routed financial document (UI08, backend pattern 3). The existing Credit Notes contracts govern display, draft writes, source-owned deletion and branch access.

| Path | Source evidence and accepted change |
| --- | --- |
| View | Start the list request on entry and defer customer and branch option reads until Advanced Filters opens. Load the editor bundle on its route. The page allocation check uses up to two database reads instead of three. The detail projection also supplies the header evidence needed by the currency and draft guards. |
| Create and update | Batch account, vehicle and job validation by reference type. Batch invoice identity and header reservation checks, journal sources for proportional reversal, and target-line reservations during the write. Load editor lookups for the selected type and add allocation controls as a batch. Source identity, financial precision, database transaction, and write-time capacity checks govern the result. |
| Delete | Load the note and linked draft journal lines in one read. The receipt, journal, allocation, fiscal period and currency guards still apply. The return to the list uses the same deferred filter options as first entry. |

Measure list first usable rows, View detail render, Create and Update from Save through result and list refresh, and Delete from confirmation through list refresh. Use the same tenant, branch, page and line counts, settings, server, network, and cache state for each comparison. Record client rendering, HTTP, SQL query count and time, and transaction/lock time where available. Runtime timings and execution plans are pending. Existing FK/index coverage supports the scoped lookups, with index changes dependent on measured query plans.

Local verification

- The Visual Studio MSBuild Debug build of `SiGma.ServerAPI.csproj` completed with zero errors.
- Angular development build completed. The emitted `creditnote.routes` JavaScript file was 223,425 bytes in the previous development build and 95,747 bytes in the new build. The new file defers the details editor through a dynamic import. These byte counts describe that file's build output.
- The isolated ChromeHeadless run passed four list and allocation dialog tests, including the advanced-filter lookup regression. ESLint passed on the five changed Angular files.
- The scoped BranchAccess test run passed 13 tests with filter `FullyQualifiedName~CreditNote|FullyQualifiedName~OpeningBalanceBatchAdministratorAuthorizationTests`.
- Both the generated recipe drift check and the document reference check passed. Source review traced the existing bilingual Credit Notes guide to the same view, edit, save and delete controls.

Suggested commits are `perf(credit-notes): batch reads and write validation` for
the backend, `perf(credit-notes): defer list and editor preparation` for the
frontend, and `docs: review view create edit and delete performance` for the
documentation. The same workstream covers the coupled screen lifecycle and
service guards.

#### Journal display performance

The Journal action invokes `GET /CreditNote/GetVoucherDetails/{id}` through the
shared document-journal dialog. The service now projects journal lines from
the scoped Credit Note in one read. Previously it materialized the document
and then read the journal lines separately. Scoped joins retain the difference
between an unavailable note and an available note with an empty journal.
The endpoint passes request cancellation through to the database read.

The SQLite regression counted two read commands on the previous code and one
after the change. It covered the original amounts and labels, deleted lines,
empty journals, and restrictions by branch and tenant. The isolated API and test
build passed with 14 tests using the Credit Notes and Opening Balance
authorization filter. Suggested commit messages are
`perf(credit-notes): read journal in one query` and
`docs: record Credit Notes journal read evidence`.

Measure click to visible journal lines for the same authorized note before
and after the change on the application environment. Separate request,
database and rendering time where available. The query uses the note key and
the journal foreign key. Review the actual SQL Server plan before considering
an index change.

The initial list, journal and existing-print slice proposes no schema change. Check attachment/audit/tax persistence only after approval of those slices. Use a clean-start model and target a verified Sigma experimental database for any later authorized migration. Choose indexes only after inspecting actual tenant/branch/date predicates and a query plan. The current list/count split and unbounded invoice-candidate read are observable source findings. No timings were measured.

| Check | Acceptance evidence |
|---|---|
| List and permissions | Date differs from creation timestamp. Inclusive range boundary, enum zero, branch/tenant access, active/voided states, missing optional IDs, stable counts, full-result export, route/context changes. |
| Counter Receivable | Source invoice 105.00 gross, 100.00 revenue and 5.00 VAT, credit 52.50. Actual journal is Dr original revenue 50.00, Dr original VAT 2.50, Cr customer A/R 52.50. Draft does not reduce ledger balance. Posting/void update only the agreed financial effect. Concurrent writes cannot exceed capacity. |
| Account and equipment types | Empty rows have valid preview states. Tax and rates remain source-owned. Partial/final equipment credit reconciles with saved source net/VAT and rejects duplicate, stale, out-of-scope or excessive source quantity. |
| State changes and output | Verify direct API access, closed period, live receipt locks, own reservations, repeat requests, rollback, retained history and tax exceptions. Compare saved journal totals and output rows. Check Arabic/English, RTL, keyboard, focus, dark theme and progress only on an authorized runtime pass. |

Packet check passed PLAN-00 and Phases 0–6. This work used source/reference review and planning. No Angular, .NET, user guide, settings or data were changed. Build, tests, lint, migration, browser, database and measured performance checks were not run. No subagents were used for this pre-freeze review.

#### Editor totals spacing and notes labels

| Concern | Book block | Reference and shared owner | Credit Notes decision |
| --- | --- | --- | --- |
| Separation before the fixed footer | UI13, UI24 | Purchase Request editor uses `sigma-u-mb-2` on the `app-summary-cards` host above `sigma-editor-footer`. | Adopt the same host gap in the Credit Note editor. |
| Notes labels in Arabic and English | UI23 | Purchase Request editor uses a feature-scoped Notes key. The shared translation pipe reads the English and Arabic vocabularies. | Bind the header Notes field to a bilingual `CREDITNOTS.notes` key and align the Arabic Reason Notes label with its English meaning. |
| Rate badge beside the original currency selector | UI13, UI19 and UI25 | `DocumentCurrencyComponent` owns the existing selector and preview and confirmation flow. The routed header grid owns field widths. | Preserve the selector and its track width and actions. Use the neighboring grid track for the accepted rate badge, with a label-row position on single-column screens. Omit the rate and date detail rows in Credit Notes. |

#### New On Account editor readiness

| Stage | Owner | Change and verification boundary |
| --- | --- | --- |
| Open Create | UI22 and Master5, `DetailsComponent.loadLookups` | Start up to four header reads without waiting for account, job, vehicle, or VAT reads. Create has no detail request. The shared page lookup status tracks the required reads. |
| Open Lines | UI2 and UI22, `DetailsComponent.readAccountLookups`, `ReferenceLookupBindings` and `TaxSettingsService` | Load account data and required VAT on first Lines entry. Save waits for a successful lookup batch. The same-context revision cancels and re-arms the reads, and first-time VAT initialization retains header edits. |
| Choose currency | UI19, `DocumentCurrencyComponent` and the frozen Notes currency contract | A new independent On Account draft can accept an explicit currency before choosing its customer. Automatic initialization still waits for the customer default. The accepted quote drives the adjacent rate badge and source-linked currency rules still apply. |
| Rate badge and automatic preview | UI19 and UI22, `DocumentCurrencyComponent` and `CurrencyService.GetRateAsync` | Credit Notes request the latest eligible rate automatically after a currency or valid date change. Keep confirmation for conversions and the existing rate-date cutoff. Show the rate and its actual effective date inside a badge sized with the editor control-height token. |

Measure cold and warm open-to-usable-header and first Lines entry in the same tenant. Use network traces to separate lazy bundle time, header lookup time and deferred Lines reads. Application timing is pending.

#### Rental Agreement selector cache

| Source | Owning rule and reference | Scope and decision |
| --- | --- | --- |
| `GET RentalAgreement/GetSelect`, `Results<DropDownSelect>` | UI2, `BaseService` and the shared Job/Vehicle reference cache pattern | The owner approved this exact endpoint. Share five-minute in-memory results per existing cache scope. Preserve the server filter for open, uninvoiced and non-voided agreements, its order and permissions. Credit Notes already uses the finite initial read and once-bound watch with matching feedback mode. |
| Committed eligibility changes | UI2, `invalidateSelectOnSuccess` and the tracked-entity realtime publisher | Invalidate after successful create, update, delete, void, reopen and positive open-agreement import outcomes. Bind the exact selector to a tenant topic for tracked RentalAgreement writes, including indirect changes. Closed-only imports create rows outside the selector. Separate movement eligibility reads and write-time checks remain authoritative. |

#### Customer selection and in-editor readiness

| Path | Owning rule and reference | Decision and evidence |
| --- | --- | --- |
| Credit Note Create/Edit currency field | UI19, UI22 and `DocumentCurrencyComponent` | Keep the cached customer default and direct, date-specific conversion preview. Render pending customer/rate work next to the rate badge in the opted-in field, keeping the rest of the header usable. Keep quote-dependent controls gated and preserve the request identity, explicit conversion confirmation, accepted snapshot and save-time currency checks. The routed editor reference `Workshop/Job/components/editor` still owns required header bootstrap through the shared page indicator. |
| Credit Note Create/Edit source lines | UI22, UI28, Master5 and `DetailsComponent.readSources` | Show one loading state in Lines while loading invoice or delivery sources. Switch to the latest customer/branch request and release loading in its finalizer. For Counter Receivable, load the fixed base-currency quote independently of invoice eligibility and retain the quote when the customer changes. Keep line mutations and Save gated during the source read. Keep failure and Retry available and continue to use the direct operational reads. |

Compare selection-to-currency and selection-to-rate-badge timings on the same tenant and recognition date, with cold and warm customer defaults. For source-linked notes compare header usability and time until eligible rows appear. Application timing remains pending.

#### Credit Note save round trips

| Path | Owning rule and reference | Decision |
| --- | --- | --- |
| Create and update draft | Master5 and BE15, `CreditNoteService` and `JournalVoucherResolver.SaveCurrencyDraftJVAsync` | Keep source, journal and reservations in one serializable transaction with the existing writer locks. Source persistence and generated-journal evidence require separate stages. Resolve the Sales link only when constructing a Sales fallback line, and resolve VAT links only where journal composition uses them. |
| Counter Receivable and On Delivery Note | BE8/15 and the frozen source contracts | Reuse the invoice and posted-journal evidence materialized within the same write after customer and source checks. Keep header and target-line reservation queries authoritative, including the refresh after removing a draft's prior allocations. Reuse the VAT link already resolved for the delivery source validation. |
| Return to Credit Notes | UI22 and `DetailsComponent.save` / `ListComponent.connectList` | The editor navigates after the API confirms the committed write. The list reads a fresh page separately. Measure the write response, lock wait and list refresh independently using the same tenant and line counts. SQL Server and end-to-end timing remain pending. |

#### Credit Notes filter disclosure

| Concern | Canonical block and reference | Owner decision and implementation |
| --- | --- | --- |
| More filters | UI4, `Workshop/Job/components/list/list.component.html`, and shared `FilterPanelComponent` / `FilterAdvancedDirective` | The owner clarified that the disclosure applies to the second row only. Use the shared advanced template, closed initially. Keep the main fields, Reset and projected actions visible when More filters is toggled. Keep the advanced values in the same form and count checked Voided Only as an active filter. Toggling does not submit, reset or reload reference options. |
| Narrow-screen Filters | UI4 topic 04/01 and shared `FilterPanelComponent` | Use the shared responsive behavior below 1200px. The screen needs no desktop opt-in or local collapse CSS. |

The scoped Credit Notes list suite passed all eight tests at 1440px in Chrome
Headless. It checked the field groups, the Voided Only count, persistent form
values and the visibility of the main row and actions across disclosure.
In-app visual acceptance is pending.

## On Account party choice · 2026-12-22

The owner requested the Payment customer/supplier choice on independent credit and debit notes. This supersedes the customer-only restriction for independent credits. Source-linked notes, rental settlements, approval rules, branch scope and existing allocations retain their contracts.

| Concern | Owner | Reference and target |
| --- | --- | --- |
| Editor | UI08, UI13, UI19, UI26 | Workshop Job routed editor and Payment details partyRole. Use PrimeNG radios, one filtered selector, permission-aware lookups, clear obsolete references and use the selected party currency. |
| Persistence | BE3, BE8, BE15, Master4 | InvoiceService and DebitNoteService. Require exactly one typed customerId or supplierId for On Account. Validate the actual tenant partner and role at the server. The existing credit FK targets Partner. Derive the detail role from the saved party. No migration or backfill. |
| Posting and reporting | BE15 journal accounts, DebitNoteService | For a credit note, credit the selected control account. Debit the chosen line account and Tax Paid for suppliers or Tax Collected for customers. Isolate supplier input tax from sales. Preserve precision, locks and journal lifecycle. |
| Authorization and verification | UI26, BE8, Master5 | Preserve Create or View plus Update and branch rules. Apply the chosen lookup permission and existing account or currency reads. Check role switches, invalid combinations, saved selection, journal direction, scoped builds and affected specs. |

### Reconciliation

- Both editors share NotePartyRoleComponent. The default is customer when permitted, otherwise supplier. With just one authorized role only its selector is shown. A switch clears both IDs and dependent contact and agreement values. Debit lines also drop the previous role's account or charge type and retain amounts. Credit uses Supplier.Lookup plus Supplier.View for the currency read or Customer.Lookup plus Partner.GetCurrency. The independent debit supplier path retains Account.Lookup. The saved partner determines the detail role. The bilingual note guide and credit party headings were updated.
- The server enforces exclusive IDs, validates party scope and type, and keeps linked credit notes customer-only. Credit supplier VAT uses TaxPaid and enters the purchase side of the tax return once. Supplier credit is excluded from invoice sales. Supplier debits keep the selected account. No migration or backfill was required.
- Local verification on 22 December 2026. Release dotnet test on SiGma.BranchAccess.Tests with CreditNote, DebitNote, InvoiceSaleReportTests and TaxReturnReportTests filters passed 42/42 with build warnings. Angular ng test in ChromeHeadless for both note folders passed 46/46 after updating the supplier lookup fixture. Angular ngc -p tsconfig.app.json --noEmit and ESLint on 15 changed UI files passed. The earlier wider run also reported a separate route-access-policy.spec.ts:924 failure for the EquipmentRentalInvoice list. The registry already exposes that list. Its policy and test remain unchanged.
- Hosted follow-up. The first customer debit for Rental and Rent returned HTTP 400. The journal builder had used document enum ordinals as ledger keys. Revised customer debits resolve the module and charge by their posting catalog. Rent without a billing interval follows the daily rental default. Unsupported pairs fail before posting. No ledger settings changed. The same Release test filter passed 52/52 after adding ten mapping cases.

### Hosted trial on 22 December 2026

ServerAPI on site 74 used 6f30f679 followed by c15bed0b. Angular on site 75 used 9782e7b6. The deployment checks matched four served scripts. Anonymous access to Authorization/me returned 401. After the API correction, Chrome signed in, loaded the dashboard and reopened all four [demo drafts](SystemAudit/evidence/NOTES-20261222-01/hosted.json). Each save sent one party ID. The detail read matched its party, branch, currency and amounts. Each three-line journal showed the party on the credit side for credit notes and the debit side for debit notes. Amounts are in AED.

| Document | Party | ID | Net | VAT | Gross | Journal debit | Journal credit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| CreditNote | customer | 73 | 125.00 | 6.25 | 131.25 | 131.25 | 131.25 |
| CreditNote | supplier | 74 | 180.00 | 9.00 | 189.00 | 189.00 | 189.00 |
| DebitNote | customer | 31 | 95.00 | 4.75 | 99.75 | 99.75 | 99.75 |
| DebitNote | supplier | 30 | 140.00 | 7.00 | 147.00 | 147.00 | 147.00 |

The four drafts were unposted at the end of the initial check. The follow-up below records their subsequent approval and void. One fresh session did not reach the dashboard within 120 seconds. A retry succeeded. Some lookup requests failed transiently and recovered after a page reload. Changing only the ID in an already open credit detail URL also left the previous record visible until reload. The detail checks used a fresh route and checked the detail response for each requested URL against the saved party and amounts.

## On Account lifecycle and navigation follow-up · 2026-12-22

Scope L. Apply the existing lifecycle contract and the corresponding DebitNoteService.Lifecycle rules. Keep source-based workflows, amounts, account mapping, rights and approval gates. No new state, user policy or migration. Verify the four unmodified trial drafts from the previous run only, in branch 2 of the hosted demo. Compare draft, approval, unapproval, reapproval and void by journal, statement, branch ledger and tax return. Use the existing native approval and void APIs. Never replay a write after a transport failure.

| Concern | Owner and reference | Target |
| --- | --- | --- |
| Routed editor 08 | UI13/22/28, Workshop Job routes and note canDeactivate | Recreate the editor on ID or creation type change, retain dirty exit and cancel obsolete reads. |
| Loading | UI02/22/28, ReferenceLookupCacheService, retryStartupRead | Limit recovery to safe transient reads. Preserve grants, context, one busy indicator and manual retry. |
| Posting and reversal | Master4, BE15, CreditNote and DebitNote native approval cycle | Reconcile posting and void against source-owned journal and effective readers without editing prior transactions. |

### Hosted financial cycle

The [API evidence](SystemAudit/evidence/NOTES-20261222-02/cycle.json) records the final state of the four trial notes. All four are now **voided**. The draft status reported in the previous section applied before this run. The test verified the original ID, type, branch, party, currency, day, amount, journal lines and eligibility before changing each record. All requests used the existing demo user's permissions. No independent posting step was needed. Approval posted the owned journal. No SQL writes, new vouchers, settings changes or attempts to restore voided records were made outside these native transitions.

| Document | Control debit | Control credit | Signed taxable base | Signed VAT | Return classification |
| --- | ---: | ---: | ---: | ---: | --- |
| Customer credit 73 | 0 | 131.25 | −125 | −6.25 | Sales, unassigned emirate |
| Customer debit 31 | 99.75 | 0 | 95 | 4.75 | Sales, unassigned emirate |
| Supplier credit 74 | 0 | 189 | 180 | 9 | Purchase box 9 |
| Supplier debit 30 | 147 | 0 | −140 | −7 | Purchase box 9 |

Amounts in AED. The comparison uses the 22 December 2026 transaction date. Party statements cover the selected party. Ledger requests filter by branch 2, so the comparison checks **movement** rather than requiring different opening populations to have the same balance.

| State | Customer closing | Supplier closing | Lines per statement | Return box 14 effect | Result |
| --- | ---: | ---: | ---: | ---: | --- |
| Pending | 5,100.00 | −50,527.82 | 0 | 0 | Baseline captured |
| Approved | 5,068.50 | −50,569.82 | 2 | −3.50 | All four journals effective |
| Unapproved with reason | 5,100.00 | −50,527.82 | 0 | 0 | Effects removed |
| Reapproved | 5,068.50 | −50,569.82 | 2 | −3.50 | No duplication |
| Void with reason and later read | 5,100.00 | −50,527.82 | 0 | 0 | History retained, actions closed |

- The six branch ledger accounts matched the sum of the original journal debits and credits after both approval passes. After unapproval and void all six matched their baseline, including total debit, total credit and line count. Balance alone could have hidden an offsetting duplicate. Each repeated approval returned HTTP 409 without changing history or journal lines. Void retained the approved status and added the void flag and history entry as specified by the [lifecycle contract](CREDIT_NOTES_LIFECYCLE_CONTRACT_FREEZE.md).
- The supplier current balance was explicitly dated 21 December by the host. SupplierService uses server today for this figure. Its closing balance for 22 December included the correct −42.00 movement. CustomerService calculates current balance across effective postings. This is a date boundary to monitor when demo server and business dates differ.
- Branch 2 has a placeholder State value that does not identify an emirate. TaxReturnEmirate therefore classified both customer lines as unassigned, and the totals still included them. No jurisdiction was inferred. Set a verified emirate before demonstrating a geographic tax breakdown. There is no tax or journal impact left from this test.

### Editor and loading reconciliation

| Operation | Finding and final owner | Verification |
| --- | --- | --- |
| CreditNote and DebitNote details and create routes | The editors capture ID and creation type on construction. The default router reused them across changes. EditorRouteReuseStrategy now checks explicit identity metadata on these four routes. Unmarked routes use the Angular default. The existing canDeactivate guard owns unsaved work and busy exits. | Test harness exercises a refused exit, an accepted ID change, default type equivalence, a different type and unchanged behavior elsewhere. |
| DetailsComponent.load and loadLookups | The existing read cancellation, destruction, access checks, inline errors, loading finalizers and manual retry remain. Individual safe detail and lookup GETs can retry once after 750 ms for network status 0, 408, 502, 503 or 504. Retry-After, permission errors and stale contexts block retry. | No retry was added to credentials, writes, posting, void or other actions. The bilingual note guide now covers document identity and retry. |
| Financial number policy | The editor and its initially locked currency child previously requested the same policy with different inline error modes. The child now mounts after the editor has a base currency and shares the required policy read. | The reference cache continues to revalidate after real-time topic joins. Those reads protect freshness when a change occurs between initial loading and subscription. |
| Settings and workflow | Kept branch, access revision, currency precision, tax defaults, source links, control accounts, approval history and fiscal checks. No changes to the save or delete contracts. | Four existing On Account drafts only. Creation and reopening were tested in the previous run. Editing, deletion, allocation and source-linked notes were not repeated against the host during this follow-up. |

The authenticated sequence contained 247 calls, with 243 HTTP 200 and four expected conflicts. The first console login took 15.59 s, Authorization/me 28.27 s and the initial three parallel credit reads 25.27–27.41 s each. The following 222 successful GETs had a median of 350 ms and p95 of 673 ms. The delay affected multiple endpoints. These client timings cannot isolate app-pool, SQL, network or provider latency. The hosted warm-up service runs in the background and a startup response alone does not prove authenticated readiness. No hosting configuration was changed.

### Verification and outstanding observations

- [Chrome check](SystemAudit/evidence/NOTES-20261222-02/browser.json). A local production-format HostedDevelopment build supplied the Angular files through Playwright interception. The test used the hosted demo identity and API, with note writes blocked in the browser. The twelve direct detail visits across desktop 1366×768 and emulated mobile 390×844 matched the persisted document number, party name, ID and selector, including back-and-forth ID changes. No reload was required. Normal detail visits made one detail request each. One synthetic 503 on credit 74 and another on debit 31 each resulted in exactly two detail requests and correct rendering. One synthetic customer-selector 503 also recovered. These three failures were injected by the test.
- A separate before trace logged two concurrent GetFinancialNumberPolicy calls during debit creation. The final build requested it once for debit creation and reused the result on credit creation. SignalR subscription refreshes are separate requests. RealtimeService.synchronize emits connected after joining, and ReferenceLookupCacheService.observeTopic marks affected data stale. The check kept those refreshes. No automatic write retry was added.
- The final login-to-dashboard sample took 34.24 seconds after a gap in testing. An earlier warm browser sample took 3.68 seconds. The timing includes browser and server work. No controlled app pool recycle or server log correlation was performed. [Availability samples](SystemAudit/evidence/NOTES-20261222-02/availability.json) were collected afterwards. All three requests per site succeeded at subscription health (10), API startup (74), UI root (75) and identity startup (81). These short checks did not reproduce a real 503. Cold latency and intermittent provider errors remain open.
- Scoped verification on Windows. The final Angular CLI ChromeHeadless run for both note folders, dashboard-startup and app-bootstrap-compatibility passed 60/60. The new router spec overrides the test bootstrap catch-all. Four layout and currency fixtures stub the loading step. They now supply the base currency, with the debit fixture also checking that the child waits for it. ESLint passed all 11 changed TypeScript files. The hosted Angular build passed with the existing initial bundle budget warning (5.08 MB vs 2 MB) and six style budget warnings. Git whitespace checks passed. No backend source change or new backend build was needed.
- UI fixes were local during this first cycle. See the hosted release below for the subsequent deployment. The API cycle used the existing demo build. Physical device checks, independent financial acceptance, valid branch geography and cold-start diagnosis remain separate. No claim of production readiness.

## Hosted UI release and independent rerun · 22 December 2026

[Angular commit c1109f29](https://github.com/hhelwany/SiGmaAngularFrontEnd/commit/c1109f2962d55c627e276d06e4317c0e2a51dbdf) was pushed to master. The tested HostedDevelopment package was published to demo site 75 only. Web Deploy reported 1,158 changes and zero warnings. The existing API on 74 was unchanged. The [browser and deployment evidence](SystemAudit/evidence/NOTES-20261222-03/browser.json) includes matching SHA-256 values for the served root page, main script and three relevant chunks. This run loaded the hosted JS and live data. It used no synthetic HTTP errors or local asset substitution.

- Chrome opened credit 73 → 74 → 73 and debit 30 → 31 → 30 at 1366×768 and 390×844. All twelve visits matched the expected document number, party ID, displayed name and selector, each with one detail GET. The second viewport was emulated.
- Changing parties on a new unsaved credit triggered the discard dialog before leaving. The first automation timed out waiting for the next form. The repeat handled that confirmation, then verified customer → supplier → customer on both forms. Debit creation fetched one financial policy and credit creation reused it. The read-only navigation pass sent no note writes.
- Dashboard loading took 25.95 s on the first run and 5.41 s on the repeat. Neither browser run recorded an HTTP 503. A separate live failure during the financial checks is documented below.

### New demo transactions

The previous voids were retained. The four records below were created and reopened through the deployed forms in demo branch 2. Each save sent exactly one party and returned HTTP 200. All four three-line journals matched the account codes, amounts, VAT and party direction from the preceding trial. The [financial rerun](SystemAudit/evidence/NOTES-20261222-03/cycle.json) used the hosted approval and void APIs on these four new records only.

| On Account | Partner | New ID | Net AED | VAT AED | Gross AED | Final status |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| Credit Note | Customer | 75 | 125.00 | 6.25 | 131.25 | Voided |
| Credit Note | Supplier | 76 | 180.00 | 9.00 | 189.00 | Voided |
| Debit Note | Customer | 32 | 95.00 | 4.75 | 99.75 | Voided |
| Debit Note | Supplier | 33 | 140.00 | 7.00 | 147.00 | Voided |

Approval and reapproval each changed the closing customer balance by −31.50 AED and the supplier balance by −42.00 AED. Tax return box 14 moved by −3.50 AED. Four duplicate approvals returned HTTP 409 and preserved the history. Unapproval and final void both restored the two statement balances, the six branch ledger accounts and tax totals to baseline. A subsequent read verified retained void history and no remaining financial effect. Branch 2 still has an unassigned emirate. The release did not change settings or grant financial or physical-device acceptance.

### Open incident on demo API 74

The financial runner recorded 211 calls including 204 HTTP 200, four expected 409 duplicate approvals and three real 503 responses. At 11:40:19 UTC, three concurrent GETs for debit 32 returned 503 in 205–210 ms. The approval state, voucher details and note detail reads recovered on their first retry in 25.64–27.18 s. The original failure and successful responses are paired under recovery in the financial evidence. The remaining successful GET sample after the first four reads had median 381 ms and p95 826 ms, including recovered GETs.

This was the API runner's read retry, separate from the simulated Angular recovery test. No failed mutation was replayed. The run rechecked status and journal before continuing. The shared failure window across independent endpoints warrants checking IIS and worker-process logs against the timestamp before attributing it to recycling or a particular query. The availability incident remains open.
