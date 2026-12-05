# Miscellaneous customer invoice — Speed parity review and implementation plan

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Reviewed | 2026-12-03, source only |
| Freeze boundary | Scope, findings, sequence and first independent slice. Downstream financial choices below remain open. No feature implementation or data changes. |

## Scope and success

Match the standalone customer-charge creation journey in the owner's 777.PNG. The user opens the existing Miscellaneous editor directly from Invoice Type, enters charges, sees the expected total, saves one draft and can print the saved identity. Further actions belong to the unified invoice list. Retain the approved Sigma workflow in [unified approval](UNIFIED_INVOICE_APPROVAL_FEATURE_REVIEW.md) and [direct navigation](INVOICE_UNIFIED_NAVIGATION_CONTRACT_FREEZE.md). Workshop jobs, sales agreements, other generators, a new invoice list, foreign-currency posting and Speed tenant-specific options outside this baseline have separate owners. Shared writers and readers are regression boundaries.

## Reference and screen readiness

Tier M, UI [08 Financial document](../../ui/screens/08-financial-document.md), backend [15 financial master/detail](../../backend/15-pattern-3-master-detail-with-financial-effect.md). Planning packet drift check passed. [Speed guide, chapter 11](../../references/speed-analysis/2026-10-27/guide_body.md#L220) and [original financial product explanation](../../references/speed-analysis/2026-10-27/library/text/b32bf2d97b99f454.txt) describe invoicing/accounting context. No dedicated workbook specification or Miscellaneous server posting contract found there.

The [dated invoice screen guide](../../references/speed-analysis/2026-10-28/sidebar/18-vouchers/screens/01-invoices.md) identifies the dialog. [Speed index C1336](../../references/speed-analysis/2026-10-28/readable/controllers/C1336--tenant.views.crs.vouchers.invoices.index.js#L169) identifies reference subtype 9. [Speed editor C1315](../../references/speed-analysis/2026-10-28/readable/controllers/C1315--tenant.views.crs.vouchers.invoices.createOrEditModal.js) supplies the behavior below. Speed numeric IDs do not form a Sigma storage/API contract. The [pinned Odoo manual](../../references/odoo-rental/2026-11-02/originals/content/applications/finance/accounting/customer_invoices.rst#L168) supports the distinction between draft and posted. Approval timing in Sigma follows the owner's explicit decision. This comparison covers code and the supplied screenshot, with no live application or database observation.

## Functional evidence and existing-state inventory

Angular paths below are relative to the invoice module's `MiscellaneousInvoice` folder unless stated otherwise. The server owner is `MiscellaneousInvoiceService` including its Read and Validation partials.

| Screenshot or reference behavior | Current Sigma evidence | Coverage and target |
|---|---|---|
| Invoice date renders date/time. From/To initially show today. One Time sits beside From. | Editor form initializes three dates and a writable transaction branch. Template uses a date-only picker and required range. Base invoice dates are non-nullable. Speed C1315 lines 119–131 clear both period dates for One Time and set a separate date. Lines 1070–1101 normalize a new invoice's local date to midnight before saving. | Partial. Model the period mode explicitly. Show invoice-date and time behavior intentionally, preserve business date across time zones. Do not infer meaningful posting time from the screenshot. Inspect a filled One Time example for the additional fields. |
| Branch, searchable Customer with search button, optional Agreement No selector, Details, Module showing Rental | Customer and branch selects filter local options. Description exists. AgreementNo is free text. No billing-module select. C1315 lines 240–345, 832–920 search agreements, reset the agreement on customer change, restrict available modules by enabled features, select the first enabled module and can derive customer/module from agreement. | Partial. Use supported enabled modules and scoped agreement search with a stable source identity. Retain optional agreement and use the shared customer picker/search. Respect writable branches and revalidate stale selections. |
| Charge Type, Vehicle, Description, Amount, add/remove row | One default row, repeatable editable rows, optional vehicle and description, editable positive amount. Charge options use a numerically filtered enum. Speed C1315 lines 1149–1163 requests configured charges by module. Sigma already stores module, charge, taxable flag and display order in ChargeSettings. | Partial. Filter and sort using configuration, maintain permitted vehicle selection, render one useful empty row. Use identical eligibility rules for lookup, preview, import and save. |
| Tax Rule showing Out of Scope, tax amount/rate, line total, bottom net/tax/gross and currency | Current editor offers the settings rate or optional zero, with placeholders in editable tax and gross cells. Only the saved grand total appears in the footer. Detail exposes stored tax per line. No line tax classification. Current TaxRule has StandardRated, ZeroRated and Exempted. | Material gap. Preserve separate meaning for Out of Scope. Treat the visible 5% and AED as example data. Preview financial values on entry and show currency and all totals. |
| Taxability depends on the charge and customer, with conditional tax code/inclusion features | C1315 lines 266–289, 452–515, 832–871 use charge taxability, exemption, conditional customer/branch tax code and inclusive/exclusive handling. Sigma's standalone writer validates rate against settings and rounds per line. The document-wide residual allocation in PriceChargesAsync currently runs for Workshop/job only. Standalone resolves customer currency and rejects non-base currency. | Partial and policy-sensitive. Use shared financial precision, customer/charge policy, captured rule and server calculation. Preserve existing currency guard. Reconcile draft preview, stored row taxes, footer, printed copy and journal before release. |
| Import Rows | Speed C1315 lines 944–1008 uploads XLSX, replaces rows with returned rows, sets module and recalculates. No import action on the Sigma editor. | Missing. Add template and staged validation. Report row-specific errors, preserve manual rows on failure/cancel and confirm replacement when rows are populated. Captured code does not define workbook columns. |
| Documents and add attachment | C1315 lines 220–237, 1122–1131 collects documents and attaches them to the save. No document collection in standalone create/detail models or editor. | Missing. Use private upload tracking, per-document authorization, save/abandon cleanup, attachment reopen/download and read-only posted view. |
| Cancel, Save, Save and Print | Sigma has protected Back/close and Save, returns to the unified list. API returns the saved ID. No Save and Print, and unified common actions omit print for miscellaneous. Speed prints only on successful save, using its returned ID. | Partial. Expose explicit Cancel. Save and Print saves once then reads the committed ID. Recommend clearly identified draft print and posted print after approval. Print failure must allow retry without saving again. |
| Other reference variants | Multi-mode charge/account entry requires a feature and permission in C1315 lines 32–65. Quantity/price, optional numbering, cost centers and tenant-specific integrations are conditional. | Excluded unless separately selected. Baseline is charge-type entry in the supplied image. No inference of instant approval, ledger posting or settings for all customers. |

## Impact map, alternatives and decisions

| Area and current owner | Decision | Impact |
|---|---|---|
| Unified create/return, shared approval dialog, branch access, ledger posting and source ownership | Keep | Current flows already handle navigation, permissions and final posting. Maintain MISC invoice permissions, revision protection and the current receivable, charge revenue and TaxCollected account owners. |
| MiscellaneousInvoiceController, standalone Add/Update/Detail VMs, Profiler, service and EF models | Extend | Persist business module separately from operational origin. Public POST currently rejects Module/JobNo, update compares source module, Read marks any module as source-controlled, and deletion checks it. Reusing Module would break ordinary manual drafts or weaken origin protection. |
| Charge selection and financial preview | Replace / Refactor | Replace the static numeric filter and editable rate-only selection with configured charges and an explicit rule where supported. Reuse financial/tax owners and allocation logic. Match backend canonical rounding; [backend backlog item 17](../../backend/19-backlog.md) identifies existing charge-account linkage. |
| Agreement selector, invoice documents, import preview and print read | Extend / Create | Reuse existing scoped lookup, protected file, import and print patterns where available. Create only the missing standalone contracts. Read the saved invoice for print, including posting status, currency and row snapshots. |
| Retired controls | Remove | Remove free-text entry and anonymous zero-rate choice only after typed replacements are verified. Keep historical document reference text readable. No source-specific form or list removal. |

Keeping free-text contract numbers is cheaper but cannot enforce ownership. Recording module in the existing origin marker would require changing all existing consumers and could misclassify a manual sale or workshop-related fee. Prefer a separate billing context. Replacing basic rate selection with a hard-coded 5% or equating Out of Scope and exempt would lose fiscal meaning. Preserve the central account mapping unless Finance approves a change. A separate charge/account mode or foreign-currency expansion would change financial permissions and posting rules beyond this request.

## Target contracts and integrations

- **Editor and list.** One routed financial editor. Proposed first tab groups the screenshot header and editable lines with visible totals. Documents may use a second tab with a count. Reuse the current form, dirty-close and editable collection owners. No change to unified list filters, default order or paging. Add the eligible Print action after a print reader exists. Keep old selection and display when a lookup refresh fails. All display text, validation, keyboard controls and RTL use shared patterns.
- **Document write/read.** Full snapshot with owned line IDs. Header carries transaction branch, customer, billing module, optional typed agreement reference, business date, period mode and its applicable dates, details and attachment links. Rows carry configured charge, optional vehicle, description, entered amount and permitted tax classification. The server owns identity, source, amount interpretation, rates, rounded allocations, currency and totals. Store sufficient snapshots for historical view/print and include financially material changes in the approval revision. Reject foreign row/document IDs, invalid scope and stale or disallowed rules.
- **Dates.** Period requires ordered start/end dates. One Time needs a distinct effective date and no invented coverage period. Inspect all shared date readers and filters before choosing subtype storage or altering common non-null dates. Avoid changing the semantics of every other invoice.
- **Approval and journal.** Save an unposted balanced journal with the manual invoice. Only the last approval posts once. Keep receipt allocation and posted-edit guards. Draft debit equals customer gross, credit equals net charges plus applicable VAT. Source workflows remain server-owned. Recheck revision, branch and permission at decision and print time.
- **Operational reads and errors.** Current create combines customer/branch/optional vehicle reference reads with common settings and financial policy; reference watchers refresh options, while detail and submission are direct. Keep reference cache context-sensitive, use scoped operational search for agreements, and cancel obsolete reads after context changes. Apply server validation on Save regardless of preview. Report the precise invalid line/setting when safe. Review the current Add override (origin guard), detail override (exact money), root read projections and approval guards before removing any forwarding method. No override removal proposed.
- **Cost and performance.** Initial form currently requests full select data; pricing checks policy inside the line loop and resolves distinct charge mappings. Measure actual requests/queries for opening, editing, saving 1/50 lines, delete guards, import and print. Batch configured charges/links, debounce scoped lookup and avoid per-keystroke calls where the shared computation suffices. No timing measurements or index proposal from source alone.

## Ambiguity register and decisions to settle

| Status | Question | Proposed handling and decision evidence |
|---|---|---|
| Confirmed | Does saving or printing post the invoice? | Owner's unified approval applies. Save creates a draft and last approval posts. Use one persisted identity for printing and retry. |
| Derived | Which module and contract can a standalone user choose? | Default first supported enabled module (Rental in the image). Keep billing context independent from source ownership. Freeze an explicit module-to-agreement-provider list, open/closed eligibility and lookup permissions for each supported module before enabling its selector. |
| Uncertain | What additional information does One Time require? | Reference clears period and sets a separate date. Obtain a filled example or owner confirmation for the field names, mandatory values and printed representation. A one-day period is not established by this evidence. |
| Missing | How does Out of Scope feed Sigma tax reporting and which overrides are allowed? | Recommend a distinct persisted classification, system-derived rate and read-only tax amount. Finance confirms classification/report mapping, precedence for exempt customer vs taxable charge and inclusive/exclusive entry using one worked mixed invoice. No new rate or account mapping is authorized by the screenshot. |
| Missing | What workbook is compatible? | Obtain workbook/template and one filled sample. If unavailable, propose a documented Sigma template with charge, vehicle, description, amount and tax rule. Describe it as Sigma-format until validated. |
| Uncertain | What copy may print before approval? | Recommend a watermarked Draft on Save and Print, final copy after posting, both through existing view/print authorization. Confirm local print policy; preserve a saved draft on print failure. |

## Data readiness, correction, migration and recovery

Before migration, verify the intended experimental company/database. Count native manual invoices separately from Workshop and Sales outputs using source links, job and module. Inspect branch grants, enabled modules, active customers/base currency, valid customer agreements, available vehicle lookups, ChargeSettings and their Miscellaneous posting links, customer-control and VAT accounts, enabled approval policy/levels, upload and print permissions. Record counts, ambiguous rows and pre-change journal totals. Current data readiness is **unverified**. Missing definitions are configuration work, not a zero-priced or zero-tax fallback.

Proposed EF migration name `AddStandaloneMiscInvoiceBillingContext`, subject to domain freeze. Reuse existing structures if they satisfy ownership. Preserve stored dates, text references, totals, approval history, attachment ownership and posted journals. Backfill a typed contract link only where ownership and identity match uniquely, and a classification only with source proof. A historic zero alone does not establish its tax category. List ambiguous experimental rows for scoped correction; no broad deletes, repricing or retrospective posting. No compatibility writers for experimental rows. Deploy schema before its writer and reader, then enable the UI. Take a bounded pre-change export/backup and verify counts, FK ownership and unchanged posted balances. For rollback disable the new entry paths and preserve new drafts/files; roll back compatible app code or restore verified development snapshot only after reconciling writes. Never drop populated financial columns or reverse a posted journal as deployment cleanup.

## Dependency-ordered delivery and acceptance

| Order | Work and phase | Acceptance example |
|---|---|---|
| 1 | Evidence/independent editor slice (P0/3). Preserve the existing write contract. Show current-policy net, tax, gross, currency when known and explicit Cancel using the current form; label current rounding until the financial slice ships. | With exclusive base-currency pricing and 5% configured, entering 1000 shows 50 tax and 1050 gross. Removing or changing the row updates the footer. No write on preview/cancel. Do not present a new tax classification yet. |
| 2 | Header and data contracts (P1/3/5). Freeze module providers, One Time and storage; introduce scoped typed agreement, dates, mapping, projections, approval revision and migration. Roll out independent header pieces before unresolved modes. | New manual Rental stays manual and editable while eligible. Changing customer clears stale agreement, a forged cross-customer/branch reference is rejected, period and one-time data round trip across locales. Workshop and Sales retain source ownership. |
| 3 | Charge/tax contract (P1/3/4). Confirm treatment, then implement configured charges and a single pricing policy shared by preview, write, read, journal and print. Verify settings and policy failures. | A 1000 standard-rated exclusive line at 5% plus 200 out-of-scope yields net 1200, VAT 50 and gross 1250. Two 0.10 standard lines at 5% and 2 decimals must total 0.01 VAT under document-rate allocation. Persist classifications separately and match every debit/credit. |
| 4 | Private files and XLSX staging (P1/3/5). Files may proceed independently of the sample workbook. Allow import only after its format is fixed. | Reopen an attachment as an authorized user. Deny cross-invoice file references. Invalid workbook line retains the original draft, cancellation makes no changes, accepted replacement recalculates totals and still needs Save. |
| 5 | Print, actions, bilingual invoice guide and reconciliation (P3/4/5/6). Wire save result and print for standalone origin, keep navigation/approvals unified. | Save-and-print makes one draft, failed print retries the same ID. Final approval posts once, rejected/failed posting leaves no ledger effect. Status and amounts on print agree with the saved record. |

## Verification, release gates and handoff

Source review completed for the screenshot, named Speed guide/controller, pinned Odoo manual, Angular route/form/DTO/actions, .NET controller/writer/validation/reads/mapping/entity, settings and current approval contract. Verify future diffs per repository. During authorized verification, cover create/edit/view/print/delete permissions, tenant and branch isolation, exact decimal serialization, module versus source provenance, one-time versus period dates, classification and rounding, file/row ownership, import retry and concurrent final approval; regress Workshop and Sales. Manually verify Arabic/English labels, narrow viewport, customer search, printable rows, keyboard order and fiscal statement totals on the verified development database. Proposed owners are Finance for fiscal/print examples and application owner for permissions, reference workbook and visible journey. Runtime, database inventory, build, tests, lint and visual acceptance were not executed. Update `modules/UserGuide/content/invoice-guide.ts` in implementation. No build/test or migration in this planning pass. No subagents or commits.

## First delivery — 2026-12-03

| Status | Owner verification pending |
|---|---|
| Implemented — source-only | yes |

| Concern | Canonical block and reference | Reconciled implementation |
|---|---|---|
| Money preview and totals | UI19 exact-money helpers; UI14 financial row layout; Credit Note editor summary cards | Miscellaneous uses `currencyRatioText`, `sumCurrencyAmountTexts`, MoneyPipe and the existing SummaryCards. The editable screen follows the standalone writer's current per-charge rounding and displays pending totals when a charge amount is incomplete. View uses the saved line and document results. The Add/Update payload and accounts are unchanged. |
| Cancel and guide | UI13 dirty-close owner; shared confirmation and invoice guide | Cancel invokes the same guard as the existing Back action. The guide covers preview, cancellation and printing in Arabic and English. |
| Posted print | UI21 print flow and ReportPrintSession; Tax Advance saved detail print pattern | The existing miscellaneous detail projection returns the posting state from the common invoice action reader. The unified list and live detail each require posted status for the app's Print action. The saved form and all saved rows flow through the shared print styles. A print retry reads the same saved invoice and sends no write request. Existing branch/view grants apply. |

Slices delivered include the editor preview and posted portion of print. The billing context and attachments require their schema and ownership work. One Time depends on its filled example or confirmed fields. New tax classification and allocation depend on the fiscal contract. Speed-format import depends on its workbook. Save and Print before approval depends on the draft-copy decision. The delivery adds a derived read field and needs no schema migration. Scoped diff whitespace checks and parser checks for four TypeScript files, one Angular template and two C# files completed. Build, tests, lint, database and browser were left unexecuted. Owner runtime acceptance should cover the 1000 at 5% example, changing and removing rows, dirty cancellation, saved values after reopen, both print entry points, multi-page output and missing print eligibility before posting.

## Follow-up implementation — 2026-12-03

| Status | Owner verification pending |
|---|---|
| Implemented — source-only | yes |

| Scope | Contract and source outcome |
|---|---|
| One Time and period | Owner delegated the choice. A manual invoice receives one explicit service date or a valid range. The service date drives both shared invoice boundary dates for reporting and has its own field on screen and print. |
| Billing reference | Rental and Lease offer searchable open and closed, non-void agreements for the selected customer and transaction branch. The server rechecks the agreement view grant and branch and saves its identity and displayed number. General supports unlinked manual fees. Billing module and source module are independent. Rental and Lease select from Charge Settings in display order. Account resolution still uses existing Miscellaneous revenue links. The demo tenant has one charge setting in each supported module. |
| Tax | Owner delegated the choice. Standalone rows identify Out of Scope independently, carry zero VAT and remain included in invoice and ledger amounts. Tax Return source deducts those rows from the reportable base, including a mixed invoice. Shared per-rate allocation drives preview and persisted VAT. Other customer-specific and inclusive tax behavior remains under the current Miscellaneous settings contract. |
| Upload | Private Media, FileField and DocumentUploadTracker own upload, display and cleanup. Creation accepts up to five images or PDFs. The upload owner, tenant, invoice view branch and already-claimed paths are checked. An attachment list is committed with its invoice. Saved files are read-only in this delivery. |
| Import | Owner selected Sigma format. Download its XLSX template and validate up to 500 rows in the editor. Accepted rows append to existing charges, except for the untouched initial placeholder. Import does not save the invoice. The same configured charge list, currency precision and current tax choices drive validation. |
| Printing | Owner delegated the choice. Save and Print uses the saved identity, shows a Draft label before posting and uses the same browser print owner as the final copy. A read failure can be retried in details. Unified approval still provides the only new financial transition. |
| In-app guide | The bilingual Invoices guide covers one-time service dates, scoped agreements, import, documents and the draft/final printing workflow. |

Three additive migrations were applied through guarded SQL batches to verified experimental SQL Server `sql5106`, database `db_a82a9c_sigmaoperations1`. These are `20261203140000_AddStandaloneMiscInvoiceBillingContext`, `20261203143000_AddMiscInvoiceOutsideVatScope`, and `20261203150000_AddMiscInvoiceDocuments`. Each checked its predecessor, history, pending unposted approval runs and expected schema. The first two compared prior row values with their persisted amounts after DDL. Tenant 1007 retained seven miscellaneous invoices and 15 charge rows. Existing rate/zero values received no new fiscal classification. Existing invoice numbers, journal links and monetary values were not backfilled.

Source validation uses the scoped Git diff, TypeScript and Angular template parsers, Roslyn syntax parsing, XML localization and the database schema read. Build, tests, lint and browser acceptance remain pending. Owner acceptance should cover a 1000 standard-rated plus 200 out-of-scope example, a one-time invoice after reopen, cross-customer and cross-branch denial, import validation and append, authorized and denied attachment reads, attach/discard/cleanup retry, draft versus final print, and unchanged Workshop/Sales source behavior.

Suggested commits are `feat: extend miscellaneous invoice billing and approval flows` for the backend, `feat: complete the miscellaneous invoice editor workflows` for the frontend, and `docs: reconcile the miscellaneous invoice matching plan` for documentation.

## Billing module list from 321321.jpg

The displayed order is Rental, Lease, Limousine, Transportation, Workshop, Equipment and Sales. General remains available at the end for an independent fee. The dated Speed editor supplies the module-to-charge-settings behavior. Sigma uses its own ModuleType values, including Equipment as configured under Charge Settings. Standalone type, default accounting links and the shared approval still apply to all seven categories.

Charge lookup and save use active, non-closing charge settings. A manual Workshop invoice may use configured workshop-specific charges. Existing Job writers still require their dedicated workshop charges. The agreement selector remains scoped to the typed Rental and Lease references because those are the providers compatible with the current agreement key. No schema change is required.

## Experimental charge settings

The owner requested definitions after the billing selector reported no configured charges. On verified experimental server `sql5106`, database `db_a82a9c_sigmaoperations1`, tenant 1007, added 28 charge settings (IDs 6–33), four per billing module. Each is active, optional, One Time, and eligible outside closure. The settings use the normal tax option. The invoice continues to determine actual VAT through its tax rule and current policy.

| Module | Seeded charges |
|---|---|
| Rental | Rent, Mileage, Fuel, Delivery Charges |
| Lease | Rent, Mileage, Delivery Charges, Other |
| Limousine | Rental, Driver Charges, Driver Overtime Charges, Other |
| Transportation | Rental, Delivery Charges, Collection Charges, Other |
| Workshop | Workshop Items, Workshop Labour, Workshop Misc, Workshop External Work |
| Equipment | Rental, Delivery Charges, Damage Charges, Other |
| Sales | Sales, Delivery Charges, Attachment Charges, Other |

Verified four eligible charge types per module and a single active existing Miscellaneous posting account for each selected type. Existing closing-only rows 4 and 5 were preserved. The operation inserted configuration only and created no invoices or ledger entries. Browser acceptance and app execution remain pending.
