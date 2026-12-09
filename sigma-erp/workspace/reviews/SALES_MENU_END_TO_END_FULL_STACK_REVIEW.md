# Sales menu end-to-end source review

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Review date | 2026-12-06 |
| Scope | Tier L. Execution of the approved [review plan](SALES_MENU_END_TO_END_MAINTENANCE_EVOLUTION_PLAN.md), Phases 0–6 as a source review |
| Outcome | Authorized corrections implemented; see the dated reconciliation below. Browser and live posting acceptance remain pending. |

## Scope, decisions and evidence limits

The owner requested the Sales menu from first data entry through closure, then
approved execution of its review plan. The later instruction authorizes selecting
appropriate answers from Speed and established business practice. The review
therefore records concrete corrective directions below, including settlement
by invoice debit and saved branch. It applies the current Sigma contracts and
general review gates. Its application work is source investigation.

The five actual entries are Fleet, SalesQuotation, SalesAgreement,
DueInstallments and UserGuide/sales, declared in
`SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:165`.
Their lazy imports are in `src/app/pages/routing.ts`. Fleet, quotation and
agreement use UI02 routed editors, action dialogs use UI09, and DueInstallments
uses UI07 with its accepted paged response. Preparation and invoice actions
have BE15 financial effects, separate from ordinary BE14 record saves.

Both application repositories had clean working trees at review entry.
Documentation changes from the planning task and unrelated book work were
preserved. One root reviewer performed the work. Shared financial contracts
and the linked consumers made sequential tracing appropriate. No subagents.
An unrelated change to backend
`tests/SiGma.BranchAccess.Tests/FleetAlertsHistoryScopeTests.cs` appeared during
the round and was preserved.
The final status also contained peer edits to AccidentBranchScopeTests and the
Fleet ServiceLog template/user guide. The Sales production scope remained clean.

Application paths below are relative to the two named repositories.
The reviewed behavioral owners are the four Sales route/component/service
trees, the Sales guide, EquipmentService, EquipmentSalePreparationService,
SalesQuotationService, SalesAgreementService and its branch allocation partial,
SalesInvoiceAllocationBuilder, their DTO/entity/EF/mapping owners, receipt
context/approval/allocation readers and writers, and the directly consumed
authorization, approval, numbering, currency and depreciation boundaries.
Actual browser, SQL, ledger execution and UI measurements were not performed.

## Priority findings

### S26-01 — P1. Agreement closure can leave the source invoice receivable open

**Confidence and owner.** Confirmed source behavior. Phase 1 financial contract,
then Phase 4 receipt/close integration. This reconfirms the November branch
reconciliation's outstanding issue.

**Trace.** `SalesAgreementService.cs:564` accepts Delivered and compares
TotalCharges with `ReceivedAmountAsync` at line 1583. That method sums the full
Amount of linked effective receipts. It has no source-debit allocation predicate.
The shared `ReceiptSettlementQueryExtensions.WhereEffectivePosted` correctly
checks approval and a live posted source journal, but also has no allocation
requirement. `ReceiptService.Allocations.cs:13` permits an empty allocation
snapshot. Its preparation/approval checks resolve targets by customer and branch,
without restricting a Sales-linked receipt to the same Sales invoice.
In the normal embedded Sales editor, Receipt `details.component.ts:369`
hides the allocations tab.

**Reproducible scenario for acceptance.** Fully invoice and deliver a sale of
1,000. Create and approve an agreement-linked receipt of 1,000 without
allocations. Close compares 1,000 against 1,000 and succeeds while the invoice's
customer debit still has no paired effective allocation. With branches A and B,
all receipt credit can belong to A while a customer debit in B remains open.
A standalone linked receipt can also select another receivable of the same
customer and branch. List, detail and due projections inherit the whole-receipt
definition, so they cannot establish invoice-level settlement.

**Selected direction.** Preserve actual collection and schedule reservation as
distinct facts. Require source-owned settlement of every live sale invoice
customer-debit line before financial close, with exact saved branch and effective
paired allocations. A pre-invoice advance remains unapplied customer credit
until matched. Apply it to compatible source debits in its branch. Cross-branch
movement needs an explicit balanced transfer through an established owner.
This review selects no new transfer journal shape. Existing customer/branch
receivable and allocation owners should be extended for the source context.
This aligns operational close with the ledger and preserves traceability.

**Consumers and acceptance.** Receipt editor/context/approval/corrections,
agreement history/close/reopen and the guide. Verify two branches, partial
allocations, a receipt allocated to another invoice, a pre-invoice deposit and
allocation reversal. Each source debit must reconcile independently.

### S26-02 — P2. Fixed Sales rounding bypasses supported currency precision

**Confidence and owner.** Confirmed fixed-rounding mismatch. Phases 1–3.
Implementation follow-up on 2026-12-06 corrected the original severity and
three-decimal example after tracing IsLedgerCompatible in the policy resolver.

**Trace.** `JournalVoucherResolver.cs:139` reads base-currency precision, and
`SalesAgreement.RecalculateFinancials:56` plus `BuildSchedule:80` use it.
`FinancialNumberPolicy.MaxCurrencyDecimalPlaces` is 6.
The resolver explicitly rejects base precision above
LedgerAmountStorageDecimalPlaces=2. The scale2 declarations in
`SalesAgreementConfig.cs:21`, `SalesAgreementItemConfig.cs:11`,
`SalesAgreementPaymentConfig.cs:11` and
`SalesAgreementInvoiceAllocationConfig.cs:17` agree with that storage limit.
Quotation item and payment-term calculations independently hard-code scale 2.
Delivery and detail billing balances round to 2 in
`SalesAgreementService.cs:460` and `:1033`.

**Acceptance example.** In a zero-decimal base currency, quotation line rounding
still retains fractional values while agreement prices round at configured
precision. The action dialog also imposes a fixed0.01 amount minimum/step.
Verify identical supported precision in quotation, agreement, stage inputs and
outputs. The earlier example at three decimal places is withdrawn because the
resolver rejects that base currency before these writes.

**Selected direction.** Use the existing currency precision and shared monetary
storage contract across quotation, agreement, schedule, staged allocations,
delivery eligibility and UI/output formatting. Reject invalid entered scale at
the input boundary. Reconcile directly affected consumers
together. Verify zero-, one- and two-decimal base currencies and rejection of3, final installment
remainder, final VAT and branch allocation sums after save/reload.

### S26-03 — P2. A valid accepted quotation can fail agreement creation on its terms

**Confidence and owner.** Confirmed. Phase 1 producer/consumer contract.

**Trace.** Quotation Add/Update DTOs, EF configuration, service validation at
`SalesQuotationService.cs:672`, and editor `details.component.ts:233` permit
10,000 characters. The agreement inherits the quotation terms, checks their
length against 2,000 at `SalesAgreementService.cs:1170`, and its DTO/EF/editor
have the same lower maximum.

**Scenario.** Save and accept a quotation with 2,001 characters of terms.
Conversion is offered, but the new agreement cannot pass validation. Changing
the copied text locally cannot solve this because the server reads the
quotation's terms again. A live quotation deposit further restricts revision.

**Selected direction and acceptance.** Carry accepted terms losslessly.
Align the agreement contract, storage and editor to the quotation's 10,000
character contract. Verify 2,001 and 10,000 characters from offer through saved
agreement and print. Preserve accepted text and existing dependency checks.

### S26-04 — P2. Reused quotation and agreement editor routes retain the previous identity

**Confidence and owner.** Confirmed snapshot-only identity handling. Phase 5.
The navigation consequence requires browser acceptance.

**Trace.** Quotation `details.component.ts:312` and agreement
`details.component.ts:359` initialize readonly record IDs from route snapshots
in their constructors. They have no parameter subscription. Save later uses
that stored ID at quotation line 634 and agreement line 863. Agreement also
captures the source quotation query parameter once. The same route definitions
serve different `:id` values. No custom RouteReuseStrategy was found in the
scoped app source. Fleet already subscribes to paramMap at its editor line 432.

**Scenario and direction.** Navigate within the live app from view/edit A to B
on the same route configuration, or replace the source quotation on the create
route. The URL can advance while the loaded form and action identity remain A.
Use a route-identity lifecycle that cancels prior reads, protects dirty state,
resets source-bound data and reloads the correct record. Verify the target ID
in the displayed record and actual Save request, including browser back/forward.

### S26-05 — P2. Missing invoice schema is converted into successful incomplete detail

**Confidence and owner.** Confirmed. Phase 3 read/error contract.

**Trace.** `SalesAgreementService.cs:1004` catches SQL error 208 while reading
staged invoices, substitutes an empty collection, then returns successful
detail and recalculates billing/delivery capabilities. Its comment describes a
temporary migration compatibility route. Invoice links and allocations are
already represented in shipped migration source.

**Direction and acceptance.** Report the exact schema dependency as a failed
read so the financial history cannot appear complete. Use the clean-start
experimental model from Master1. Verify a missing required table produces a
visible actionable error, and an empty real invoice history remains a valid
empty result. Schema deployment itself remains unverified.

### S26-06 — P2. Sidecar approval reversal does not classify terminal Sales agreements

**Confidence and owner.** Confirmed missing lifecycle classification. Phase 4
approval integration.

**Trace.** SalesAgreement is registered in DocumentApprovalCatalog as tracking
outside NativeSources. `DocumentApprovalSourceReader.AllowsWorkflowReversal:113`
has explicit operational-state guards for Rental/Lease agreements, bookings,
SalesQuotation and trips, but a SalesAgreement with Status Closed or Cancelled
falls through to `return true` at line 146. It has no directly mapped
JournalVoucher FK to activate the journal veto. The returned capability is used
by `DocumentApprovalService.cs:308` and `:689` for step reversal.
Source revisions can invalidate an earlier approval run. The confirmed gap is
the terminal-state capability and a workflow started/approved on that terminal
source, which StartAsync does not exclude for this sidecar type.

**Direction and acceptance.** Classify the Sales lifecycle explicitly in the
existing source reader. Terminal Closed/Cancelled states block approval
reversal, while supported editable states follow the accepted approval model.
This finding concerns reversal of the tracking workflow. It does not claim
that such reversal changes the agreement's operational Status. Verify actual
capability and decision response for each state.

### S26-07 — P2. Sales agreement list inputs remain broader than its reviewed contract

**Confidence and owner.** Confirmed contract/performance gap. Phase 2, BE9.

**Trace.** `SalesAgreementService.GetManyAsync:588` passes the incoming
dictionary into `Service.ListQuery:892`. That path reflects direct entity
and navigation property names in `BuildFilterPredicate:545`.
`ReviewedListFields.cs:55` returns immediately for an unregistered resource,
and its resource table has no SalesAgreement entry. Thus a direct predicate
such as Filters[DiscountAmount] influences membership despite being outside
the recorded Sales list filters. Unsupported direct fields are not rejected.
Omitting both paging parameters also reaches the base NormalizePaging unpaged
branch and materializes the complete agreement list.

**Direction and acceptance.** Define direct, grid and sort allow-lists at the
owning endpoint using its actual list fields and approved search aliases.
Use bounded defaults for this list and retain bounded all-pages export through
the existing frontend helper. Verify absent/partial paging, false/zero, invalid
enum/date, unsupported fields and authorized count/page/export membership.
This review establishes the broader input contract, without claiming a proven
cross-tenant disclosure.

## Existing coverage gaps and selected answers

| Gap | Evidence and disposition |
|---|---|
| R26-01. Quotation versus agreement VAT rounding | Quotation `SalesQuotationItem.Recalculate:16` rounds per line, while agreement `RecalculateFinancials:56` taxes the combined net. This is the previously recorded transitional quotation exception, still present. Two separate 0.10 lines at 5% give quotation tax 0.02 and agreement tax 0.01. The accepted offer total can therefore change at conversion. Select the canonical document-by-rate VAT owner for the corrective contract and preserve an explicit accepted-total invariant. Test full down payment as well as installments. A new corrective contract is needed before changing the frozen exception. |
| R26-02. Reference-product completeness | Speed declares finance-cost/EMI controls, payment-plan editing, change/transfer vehicle, early settlement, additional charges, agreement statement, cheque actions and per-installment invoice actions. These are not all supplied by the current Sigma Sales surfaces. Keep them visible as missing or partial reference coverage. Their detailed server/accounting semantics are unproven in the frontend snapshot. They require bounded domain contracts if included in a later extension. |

The selected answers above follow the owner's instruction to resolve choices.
The same quotation financial handoff has an explicit single-rate boundary:
`SalesAgreementService.cs:1166` refuses a quotation with more than one saved
line rate, while quotation tax policy permits zero when tax is optional.
Mixed-rate accepted offers therefore require the later grouped-tax contract
before conversion can cover them.
An additional policy question is unnecessary for lossless terms, correct route
identity, currency-consistent persistence, explicit schema failures and bounded
list inputs. The residual cross-branch transfer implementation still needs an
existing owner and balanced document contract before it can be implemented.

## Reference evidence and comparison

Read the Speed guide section 11 on invoices, collection, deposits and allocation,
then the original local explanations S111
`2026-10-27/library/pages/4f271b020c9fa225.html` and S182
`pages/c555b4b275c5325e.html`. S111 declares accounting/asset capabilities.
S182 explains Lease quotation headers, rows, filters and actions. It supplies
grouping context and cannot establish Sales posting or disposal rules.

The 2026-10-28 Sales sidebar has Fleet, quotation, agreement, due installments
and Settings. Read all five screen entries and the cycle index, then targeted
code in C0800, C0811/C0812, C0784/C0786, C0798 and C0817.

| Reference slice and source | Sigma comparison | Disposition |
|---|---|---|
| C0812 lines 395–447, create agreement/receipt from quotation | Quotation actions pass the saved quote ID to agreement or embedded receipt with its own identity | Matched flow. Terms and VAT handoff findings apply. |
| C0784 calculation and installment methods; C0786 view/create/edit/close and receipt | Agreement units, schedule and financial actions exist | Partial. R26-02 records additional reference capabilities. Sigma's invoice-before-delivery and asset preparation remain governed by its accepted contracts. |
| C0798 lines 129–150, collect/edit method from due row, plus cheque/invoice actions | Sigma DueInstallments reads, filters and outputs rows. Collection occurs from the agreement | Partial functional coverage. Direct action expansion needs a scoped contract. |
| C0800 Fleet and C0817 Settings | Sigma uses Equipment with branch/model/chassis/cost and general numbering/tax/account owners | Partial. It has its own sale preparation action and shared Administration settings. A fifth reference Settings menu is not silently added to Sigma. |
| S111 asset disposal versus Sigma transfer-to-stock | Explicit financial asset, posted depreciation, carrying-value snapshot and posted transfer | Sigma-specific contracted financial treatment. Speed evidence does not prove that server rule. |

For the specific missing distinction between a receipt and invoice settlement,
read the pinned Odoo 19 local `customer_invoices.rst`, “Payment and
reconciliation”, after Speed. It explains that invoice payment needs accounting
reconciliation. Use that concept alongside Sigma's paired-allocation owner and
the November branch contract. The review makes no claim of full product
equivalence. No supplied screenshot or reviewed video in this round.

## Workflow, settings and authorization reconciliation

| Screen or handoff | Verified producer → consumer and effect | Result |
|---|---|---|
| Fleet prerequisites | Equipment model/make/type/branch references → EquipmentService validation and branch write boundary; root status/cost are guarded | Source guards found. Master records and live scenario data remain unverified. |
| Used asset preparation | Returned custody and explicit same-branch asset → EvaluateAsync → token revalidation under sale→depreciation locks → source snapshot, final depreciation and transfer journals | Source conformity for identity, account roles, open period, coverage and carrying value. Prepared zero cost is explicitly permitted. SQL rollback/posting acceptance pending. |
| Post-preparation consumers | HeldForSaleDate → DepreciationService source selection and HeldForSaleDepreciationSnapshot. Rental/sale guards reject incompatible custody or reuse | Existing owners identified. No competing depreciation/disposal design selected. |
| Tax and currency | Common Settings → ITaxPolicyService → quotation ResolveRate and direct agreement ResolveTaxRate. Customer billing currency/base fallback → saved CurrencyId. FinancialNumberPolicyResolver → base precision | Server authority found. S26-02 and R26-01 affect monetary continuity. UI optional preview reads may fall back. |
| Numbering | SettingsDocumentNumberModel → CodeCreateService lines 53–80 → SalesQuotation, VSA and SDN | Source uses quote prefix and date/branch options, VSA fixed prefix and combined year/month flag, SDN fixed series. Missing settings still take the existing ticks fallback. Manual/length reference options are partial coverage. |
| Quotation approvals | Pending → internal approval → customer approval → conversion; expiry and linked document guards at actual services. DocumentApprovalCatalog/NativeSources own human approval integration | Source transition and dependency checks found. CustomerRejected has no revise/edit/delete path, as the current guide states. |
| Agreement process/state/approval | Direct agreement optional quote link; a linked quote must be accepted, unexpired and unused. Aggregate state owns invoicing, delivery, close/cancel. DocumentApproval is sidecar tracking | Three layers classified. S26-06 is the terminal tracking-reversal gap. |
| Agreement reservation and edit | Serializable sale lock, current unit/model/chassis/cost checks, branch snapshots, child ownership, snapshot reconciliation and financial lock after receipt reservation | Source safeguards found. Receipt drafts reserve terms/capacity while effective receipts alone enter Paid. |
| Invoice and handover | Fixed budgets and historical branch allocations → posted invoice/JV → sold unit and once-only cost → eligible delivery and unique handover | Source matches staged amount/unit/final intent at the supported scale. Delivery freshly checks posted invoice and unit state. S26-02 affects precision. |
| Receive and correction | Embedded context starts a new receipt ID, fixes source/customer/currency, saves draft → approval/posts → effective projection. Void/unapprove/reduce rechecks and can reopen Closed to Delivered | Correct identity fix remains present. S26-01 prevents proving full financial settlement. |
| Access | Frontend route registry and action requirements → PermissionEndpointResolver, PermissionPrerequisites and server filter → branch query/write boundaries | View/create/edit/action prerequisites found. Saved SalesAgreementItem branches govern access. BranchScopeRegistry.Sales requires all historical sale branches. Sent-write callbacks are context fenced. HTTP denial and concurrent revocation scenarios remain unexecuted. |
| Guides and print | Existing bilingual Sales guide has five topics and the business sequence. Shared ReportPrintSession and template print classes handle editor/report output | Guide covers the current implementation and explicitly hides Sales receipt allocation. Update financial close and affected steps with a corrective implementation. Visual acceptance pending. |

## Read, write and action contracts

| Surface | Grid order beside ListVM fields | Reconciliation |
|---|---|---|
| Fleet | plateNo, make, model, vehicleType, interiorColor, isActive, saleStatus, branch, chassisNo, engineNo, purchaseDate, purchaseCost. EquipmentListVM has those same fields plus Id | Matched displayed/read shape. Shared row action slot supplies actions. Date and money cell roles are explicit. |
| Quotation | no, date, validUntil, customerName, customerCode, amount, status. SalesQuotationListVM adds Id and SalesAgreementId for action targets | Matched list projection. VisibleCustomers protects joined labels. Filters cover no/customer/date range/status/internal and customer approval plus grid. Count and clamped page share query. |
| Agreement | no, date, customerName, customerCode, totalCharges, outstandingAmount, status. SalesAgreementListVM has those fields and Id | Matched fields. Date range and generic no/customer/status/search plus grid operate before count/page. S26-07 records the unrestricted extra direct predicates. Outstanding follows S26-01's receipt definition. |
| Due installments | agreementNo, customerName, plateNo, srNo, type, dueDate, amount, paidAmount, remainingAmount, status, overdueDays, chequeNo, bankName. DueInstallmentListVM adds PaymentId and AgreementId | Matched. Report groups effective receipts across the whole agreement schedule before applying the requested due-date range. Totals cover the complete filtered set. Output fetches every bounded page from the applied query. |

Writes keep server-owned number, status, tax/totals, paid amounts and tenant out
of editable inputs. Agreement constructs its aggregate directly. Equipment
mapping explicitly ignores asset/preparation/stock snapshot identities and
reconciles documents/warranties. Quotation maps editable header/lines and uses
tax policy and owned child IDs. Delete/cancel before invoicing release reserved
units and the quote, with receipt/dependency guards. Sold/delivered units cannot
be reactivated. Generic invoice update/remove/void owners refuse Sales-owned
invoices. A complete after-invoice sale return/cost/ownership reversal remains
outside the current Sales contract.

## Loading, cache, shared UI and performance

| Read/operation | Owner and lifecycle | Source finding or limit |
|---|---|---|
| Fleet list/detail and reference bootstrap | Fleet request subscriptions pair global start/finalize. Shared ReferenceLookupStatus aggregates required choices, tables suppress a second mask. Detail paramMap resets the old record | Source progress owners found. Branch choices use the opted-in BranchService and watch/refresh. CarMake/CarModel/VehicleType reads retain direct contracts. |
| Quotation list/detail/lookups | Global page reads, CustomerService finite bootstrap and ReferenceLookupBindings watch, direct model read and optional tax preview. Dialog rejection/receipt reads have their local owners | Source ownership and inline retry found. S26-04 affects parameter replacement. |
| Agreement list/detail/lookups | Global read and Save lifetimes. CustomerService opts into shared cache, bank and available-unit reads stay direct. Precision policy is direct, tax singleton retains its shared owner | No new cache was inferred from endpoint names. S26-02 affects precision. Initial optional preview fallback remains documented. |
| Preparation and invoice/delivery dialog | Local cancellable read status, stale response/session fences, explicit retry. Writes have their own busy/global lifetime and result processing | Source lifecycle found. Modal visibility and mid-write revocation need runtime acceptance. |
| Due search/page/output | Global subscribed start/finalize with access cancellation. Required customer bootstrap uses page status. Complete output uses fetchAllPages and retains applied filters and failed-operation retry | Source coverage found for full output and error recovery. Live row consistency across concurrent page reads is unverified. |
| Shell and layout | LayoutComponent line 53 defaults showPageLoading to true and template line 70 renders the shared host. Sales routes carry no suppressing metadata | Shared full-height editor shells/tabs/section/table/summary/footer and responsive/RTL tokens are adopted. Actual breakpoints, focus and visual contrast remain pending browser checks. |

View, Create, Edit and Delete were traced separately through their source owners.
Fleet View uses count plus paged projection; edit loads saved detail and required
catalogs, then reconciles two child collections under sale/equipment locks.
Create validates references and duplicates before saving; Delete checks inbound
usage and removes its children. Quotation View has scoped labels and a bounded
projection; Create/Edit resolve policy and recalculate each row, then save the
aggregate; Delete checks linked records before soft deletion. Agreement View
splits invoice-link child collections and performs additional receipt/delivery
reads. Create/Edit check stock/cost/context, recalculate and synchronize schedule
under the sale lock. Delete loads the aggregate and releases units after guards.
Financial actions resolve accounts and save the document/JV/source in the
guarded transaction. DueInstallments has no CRUD timing paths.

Source uses SQL count/aggregate/page operations and ID-tied ordering. The due
report's allocated-before self-join and agreement detail history growth are
measurement candidates. Existing indexes include agreement tenant/date,
quote uniqueness, schedule agreement/date, unit reference, preparation tenant
unit/asset uniqueness and invoice allocation tenant/link/item uniqueness.
A candidate schedule index including Type/Date/SrNo needs an actual plan and
representative data before recommendation, considering write/storage cost and
overlap. No index change was selected. No source-only timing or SQL query count
is presented as a measured performance result.

Override/forwarding inventory compared EquipmentService, SalesQuotationService,
SalesAgreementService and SalesQuotationController with the actual base
Service/SiGmaControllerBase dispatch. Keep write overrides for aggregate/state,
locking and dependency rules, read hooks for computed projection and scoped
filters, and forwarding detail/navigation methods because the inherited methods
use deep entity mapping without the feature projection/paid calculations.
Keep unsupported quotation compatibility overrides for explicit rejection.
Frontend Sales has no overriding method inventory in the inspected production
files. No confirmed redundant member qualified for removal. Feature services
retain typed transport helpers and use the shared HttpClient/interceptor path.
No extraction was performed in this source review.

## Screen data readiness, correction and verification

| Screen/scenario | Required fixture and checks | Evidence/classification and correction rule |
|---|---|---|
| Fleet/prepare | Fictional free trade unit, returned used unit, explicit same-branch asset with posted depreciation, an in-custody unit and fully depreciated zero-value unit | Models, guards and migration source inspected. Live data unverified. Correct the owning writer for a recurring defect, then reconcile any bounded experimental repair with financial dependencies. |
| Quotation/convert | Valid and expired quotes, accepted terms of 2,001/10,000 characters, two same-rate lines with a rounding residual and a saved deposit | S26-03 and R26-01 are current writer/consumer gaps. Retain accepted terms and saved history. |
| Agreement/bill/deliver | Direct and quote-linked sales, two saved branches, conflicting unit reservation, amount/unit/final billing and repeated delivery | Source guards found. S26-02 and S26-04 affect saved amounts/identity. Verify exact unit, branch, invoice and handover IDs after save/reload. |
| Receipt/close/correct | Unapproved, approved and voided receipts, unapplied deposit, same-customer wrong-invoice allocation and one unsettled branch | S26-01 is a current integration gap. Verify customer debit allocation and balances independently from receipt totals. Retain posted source history. |
| Due/guide | Overdue/future/paid rows, more than one page, empty result, denied customer selector, EN/AR print and guide | Source report and static language checks completed. Live rows, before/after balances and rendered output unverified. |

The repository contains migrations
`20261027201024_CompleteSalesAndEquipmentRentalFinance` for preparation/finance
and `20261109030252_AddWorkshopJobExecutionBranch` for sale item BranchId and
SalesAgreementInvoiceAllocation. Their presence supersedes older documentation
that only proposes the schema. Actual applied migration history is unverified.
The later correction requires a terms-only schema change; monetary storage
stays at its supported scale (S26-02 correction). No compatibility fallback is selected
for old experimental rows. Rollback for this round is a scoped documentation
amendment. Any later financial/data correction requires before/after links,
counts, allocations and balances.

## Final scenario reconciliation and next implementation order

| Scenario | Source result | Required next evidence |
|---|---|---|
| Ordinary direct or quotation-linked sale | Input, reservation, invoice, cost, delivery and receipt paths mapped | S26-01 settlement and the conversion/precision findings prevent financial closure acceptance. |
| Used rental fleet to sale | Explicit preparation and cutoff/cost/stock owners present | Apply known schema in verified test environment if needed, then verify effective postings and physical custody. |
| Two branches with staged invoice and partial delivery | Saved per-unit budgets and branch snapshots found; cost set is restricted to still-reserved units; posted-invoice guards found | Test amount→unit→final sequence, final tax and once-only unit cost with actual journals. |
| Draft/rejected/voided receipts and correction | Only effective approved posted receipts enter paid projection; receipt corrections can reopen a closed agreement | Add exact source settlement invariant and reversal coverage. |
| Access revoked, wrong branch, same editor changing record | Permission and branch owners traced | S26-04 route fix and S26-06 terminal approval guard, then actual HTTP and browser scenarios. |
| Report, language, print and guide | Field, query/output and static translation consistency checked | Visual/print acceptance and live financial report reconciliation. |

Suggested corrective order after an implementation request is shared settlement
and precision contracts, then producer/schema/receipt fixes, quotation conversion
continuity, frontend route lifetime, explicit terminal approval/schema errors,
list input contract, and final report/guide reconciliation. This ordering keeps
financial consumers on the same source contract.

## Executed checks and pending acceptance

- Source-only TypeScript AST parsing covered 36 production Sales files with
  zero parse diagnostics. This does not establish Angular template/type build.
- Static vocabulary comparison found 469 keys in each of EN/AR across Fleet,
  SalesQuotation, SalesAgreement and DueInstallments, with zero missing keys.
  All 325 distinct static keys from those namespaces used in Sales production
  templates/TypeScript resolved. Dynamic keys and wording quality remain
  subject to their source/owner review.
- Existing Sales allocation/branch/preparation tests and Angular access/action/
  editor specs were inspected as evidence of intended coverage. They were not
  executed. Inspection did not establish end-to-end closure or precision acceptance.
- Packet drift checks passed for all eight packets at entry. Documentation link,
  whitespace and final scoped repository status checks accompany this handoff.
- Application build, automated behavioral tests, changed-file lint, browser,
  database queries/posting, migrations, benchmarks, commits, push, deployment,
  Graphify and the Sigma MCP were not run in this source-review execution.

Files authored in this round are this report and updates to the approved plan,
Sales current-state entry and review index. Application source is unchanged by
this round. Suggested documentation commit is
`docs(sales): record end-to-end source review and financial gaps`.

## Authorized corrective implementation reconciliation — 2026-12-06

This section supersedes the open-source dispositions above; the original review
remains historical evidence. The owner subsequently requested implementation
and routine decisions from Speed/current business practice. The consumed handoff
is [the corrective contract](SALES_MENU_CORRECTIONS_CONTRACT_FREEZE.md).
Phases 1–6 apply to S26-01..07 and R26-01. No screenshots were supplied.
R26-02 remains a future feature extension outside this corrective scope.
No material business decision remains unresolved for the implemented slice.

### Source conformance, contracts and changed files

| Concern / owning pattern | Final implementation | Evidence / limit |
|---|---|---|
| S26-01 / BE15, existing Receipt/JV allocation owners | New SalesAgreementSettlement and separate result file match exact source invoice customer debits against effective linked receipt credits. Match requires tenant, customer, account, currency and saved branch. Count existing usage at both endpoints; reject ambiguous header-only evidence/over-allocation. Oldest compatible sources first; repeated matching is idempotent. | Executed focused settlement/service tests. No invented transfer journal. |
| Financial trigger integration | Agreement invoice and Close call the matcher; Close also requires all invoices posted, invoiced total equal to accepted total, and zero invoice debit balance. Receipt approval matches after posting. Receipt and generic JV allocation paths reject Sales receipts allocated outside the exact sale invoices. | Sale then allocation lock order retained; invoice/Close remain Serializable. Live SQL concurrency pending. |
| S26-02 / financial policy; R26-01 / VatPolicy | Quotation domain/service use configured precision and document VAT allocation by rate, retain installment remainder, round saved prices/down payment and reject prices that round to zero. Agreement conversion verifies accepted net/tax/gross; detail/delivery and invoice input use configured precision. | Supported base precision 0/1/2; resolver rejection above ledger storage 2 tested. Original 3-decimal-loss example withdrawn. No monetary column change. |
| S26-03 / BE3, EF, UI02 | Agreement DTO, service, EF and editor accept quotation terms up to 10,000 characters. | Migration applied; accepted text retained. |
| S26-04 / UI02, Fleet paramMap reference | Editor identities bind paramMap and agreement quotation query changes. Previous reads cancel and record-bound arrays, lookups, documents and policy bootstrap reset. Mode-sensitive presentation avoids cached computations over mutable mode. Agreement Create reruns guards on query changes before discarding dirty uploads/source. | Quote/agreement replacement and retained access/sent-write tests passed. |
| S26-05 / ordinary UI22 read failure | SQL208-to-empty-history handling removed. Required schema failures propagate to error/retry. | Source/build evidence; deliberate missing-schema runtime check pending. |
| S26-06 / sidecar approval owner | Closed/Cancelled SalesAgreement blocks workflow reversal. | Executed regression; editable tracking retained. |
| S26-07 / BE9, list owner | Reviewed direct/grid/sort allowlist; default page1/size15, clamp size1..100, always Skip/Take. | Executed tests; all-page frontend export retained. |

Agreement grid fields remain no/date/customerName/customerCode/totalCharges/
outstandingAmount/status; ListVM has these plus Id. Allowlist also permits the
minimum identity field. No extra columns or editable calculated totals were
added. Existing quotation AutoMapper maps remain; agreement retains explicit
aggregate construction. Calculation remains server-owned. The matcher reuses
JournalVoucherAllocation and its effectiveness owner across three trigger paths;
no competing payment table, UI/cache/confirmation/upload owner was introduced.
Named result types have separate files. No wider shared extraction qualified.

Frontend changed files: quotation and agreement detail TS/HTML/specs, agreement
action dialog TS/spec, agreement routes, scoped tsconfig.sales-verification.json
and bilingual sales-guide.ts. Backend:
Sales quotation/agreement services, quotation entities, settlement helper/result,
receipt allocation/approval, JV allocation, approval reader, list allowlist,
agreement DTO/config, message resources, migration/designer/snapshot and focused
tests. Unrelated Fleet, Movements and Payments edits were preserved.

### Database evidence and rollback

Applied `20261206065230_ExpandSalesAgreementTerms` through EF by exact ID to
verified experimental `SQL5106.site4now.net` / `db_a82a9c_sigmaoperations1`.
Configured target and actual DB_NAME matched. Baseline: 84 migrations through
`20261205212517_AddStockPurchasePaymentReceipt`. Reviewed SQL and snapshot
change only the agreement terms property; SQL widens the column and inserts
migration history. No unrelated pending migration was applied.

After: 85 migrations, latest ID as above; terms changed from nvarchar(2000),
max_length4000 bytes, to nvarchar(max), max_length-1, matching EF/DTO maximum10000.
Agreement and quotation row counts remained7 each. Zero terms exceed10000 before
or after. No business-row repair, ledger posting, allocation or branch change
was executed against that database. No new index/constraint was required.
Down narrows to2000 and requires data review if longer terms have since been
saved. Deploy the API/editor together. Historical accepted quotations with VAT
mismatches fail conversion explicitly; no silent repricing or compatibility path.

### Verification

Commands ran from the owning repositories. Initial .NET attempts exposed a
missing exception import, fixture warning-provider mismatch and incorrect
residual-tax expectation, all corrected. A shared compiler lock required a
serial rerun. Initial Angular --include still compiled unrelated specs through
the broad tsconfig.spec.json and failed on existing non-Sales types. A task-scoped
config extending it restricts include to the three affected specs and d.ts;
no unrelated source was edited. Quote/agreement logic tests isolate their templates;
the normal application build separately compiles the production template.

```powershell
dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -m:1 -p:UseSharedCompilation=false --filter "FullyQualifiedName~SalesMenuCorrectionsContractTests|FullyQualifiedName~SalesAgreementCorrectionServiceTests|FullyQualifiedName~SalesAgreementSettlementTests|FullyQualifiedName~DocumentApprovalNativeReversalTests|FullyQualifiedName~SalesInvoiceAllocation|FullyQualifiedName~SalesAgreementBranchSnapshotServiceTests|FullyQualifiedName~SalesBranchWriteTests|FullyQualifiedName~SalesBranchReadTests" --verbosity minimal
dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore -m:1 -p:UseSharedCompilation=false --verbosity minimal
node --max-old-space-size=6144 node_modules/@angular/cli/bin/ng.js test --watch=false --browsers=ChromeHeadless --ts-config=tsconfig.sales-verification.json --include=src/app/modules/Sales/SalesAgreement/components/details/details.component.spec.ts --include=src/app/modules/Sales/SalesAgreement/components/action-dialog/action-dialog.component.spec.ts --include=src/app/modules/Sales/SalesQuotation/components/details/details-access-lifetime.spec.ts
node --max-old-space-size=6144 node_modules/@angular/cli/bin/ng.js build --configuration development
```

Final scoped .NET tests: **78 passed, 0 failed, 0 skipped**. The cross-branch
existing-allocation regression is included. Angular tests: **36 passed, 0 failed**.
The normal development application build passed. ServerAPI build passed;
incremental standalone build reported zero errors/warnings (full test compilation
still reports existing warnings outside Sales). Compilation does not prove live
browser or posted financial correctness.

Changed-file ESLint passed for all ten changed Sales/guide TS/HTML files:
quotation detail TS/HTML/spec, agreement detail TS/HTML/spec, agreement action
dialog TS/spec, agreement routes and sales-guide.ts. Command was
`node node_modules/eslint/bin/eslint.js` followed by those explicit file paths.
Scoped whitespace checks passed in all three repositories; backend used
`git -c core.whitespace=cr-at-eol diff --check` because resource files are tracked
with CRLF. All three changed resource keys occur once with nonempty values in
both EN/AR resources. Sales artifact file links passed. Recipe drift check passed
all eight packets and Check-BookReferences.ps1 exited0. The current-state file
remains below4KB. Generated packets were checked against their owning templates;
no generated file was edited directly. Root reviewed the complete scoped diffs
in each actual repository and the new helper/result/tests/migration sources.

### Guide, performance, delegation and owner acceptance

Guide: src/app/modules/UserGuide/content/sales-guide.ts, existing Sales guide menu
and /UserGuide/sales. EN/AR now cover exact invoice/branch settlement, automatic
compatible matching, cross-branch unapplied advances, allocation reversal guards,
document VAT/precision, quotation continuity and the expanded terms limit.

View retains page-bounded list queries and now exposes failed invoice history.
Create/Edit resolve precision once per writer; no per-line roundtrip was added.
Invoice/approval/Close add source/effective-allocation queries under existing
locks; generic allocation validates Sales provenance per submitted source row.
Delete behavior is unchanged. No speculative index was added. Actual operation
timings, large-history lock duration and branch-heavy SQL plans remain pending;
no measured performance improvement is claimed.

Final settlement review added a regression proving that an existing effective
allocation with different endpoint branches must fail rather than settle the
invoice. The regression first failed (no exception), then the matcher gained
explicit paired-line checks for customer/account/branch/currency, opposite
debit/credit direction, journal identity/approval, valid precision and capacity.
This validates old allocation evidence as well as new matching candidates.

Owner checks: direct and quote-linked sales, long terms, currency0/1/2, equal-rate
VAT residuals, amount/unit/final invoices, partial/full handover and exact source
IDs. Independently inspect invoice debit balance and receipt credit capacity;
test advance before invoice, partial/repeat matching, other-branch credit,
unrelated-invoice denial and terminal sidecar reversal. Verify access/dirty-route
changes, errors/retry, EN/AR, RTL/theme, keyboard, print/export and guide rendering.
These browser, visual, live-ledger and SQL performance checks remain pending.

Three bounded agents contributed after contract freeze: backend contracts,
frontend editors, settlement helper/tests, inheriting the parent configuration.
Non-overlapping ownership reduced overlap. Agents stopped at usage limits;
root reviewed/integrated persisted edits, corrected compile/fixture/lifecycle
issues and completed verification/migration. Cross-layer decisions and final
review remained root-owned; no new delegation in the final continuation.

No full suite, application/browser automation, commit, push, deployment,
Graphify, retired-guide read or Sigma MCP ran. Suggested commits only:
backend `fix(sales): reconcile invoice settlement and quotation contracts`;
frontend `fix(sales): refresh editor identities and monetary previews`;
documentation `docs(sales): reconcile end-to-end corrective implementation`.
