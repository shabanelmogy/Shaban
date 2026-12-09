# Sales menu end-to-end review plan

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope and date | Tier L, plan for a source-only review, 2026-12-06 |
| Owner authorization | Owner requested execution, then authorized selecting appropriate answers from Speed and general business practice |
| Execution evidence | [End-to-end review and corrective reconciliation](SALES_MENU_END_TO_END_FULL_STACK_REVIEW.md). Review slices 1–7 covered; later authorized corrections consume their separate contract. Runtime acceptance remains pending. |

## Outcome and scope

Trace one sale from first input to operational delivery and financial close. For every handoff identify the actor, prerequisite, source record, writes, resulting balances, failure behavior and next permitted action. Include every Sales menu entry and only the portions of Customers, Equipment Rental, Assets, Accounts and Vouchers that supply, consume or reverse a Sales fact. Exclude general rental operations, unrelated management reports, implementation and live execution. Approval of this plan starts a source review.

## Existing state, screen readiness and reference evidence

The sidebar in `SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts` has five Sales children. Follow their imports from `src/app/pages/routing.ts`. The Fleet, SalesQuotation and SalesAgreement lists have routed editors (UI02). Preparation, delivery and other single-action dialogs use UI09. DueInstallments is a paged report (UI07, BE17). The Sales user guide is a separate content route. Shared financial documents use their own financial action/approval contracts (UI08, BE15). The agreement aggregate and quotation details use master-detail responsibilities (BE14). Verify actual calls and access at review time.

The planning inventory includes the Sales menu, feature routes, Sales guide, SalesAgreementController actions, agreement close guard and November financial and access amendments. Start from [current state](SALES_CURRENT_STATE.md), the [cycle contract](SALES_CYCLE_CONTRACT_FREEZE.md), the [Fleet contract](SALES_FLEET_CURRENT_REVIEW_CONTRACT_FREEZE.md), the [financial amendments](SALES_EQUIPMENT_FINANCIAL_COMPLETION_CONTRACT_FREEZE.md) and [branch reconciliation](Authorization/USER_BRANCH_ACCESS_FINAL_RECONCILIATION.md). Use the SalesQuotation, SalesAgreement and DueInstallments access freezes for their own consumers. Older October notes about missing preparation and unresolved final-stage VAT are superseded as design questions. Source conformity and deployed behavior require distinct evidence.

During discovery read relevant Speed guide/explanations first, then the dated Speed code evidence, then pinned Odoo materials only for a remaining comparable gap. Cite the exact section or code location used and mark unsupported comparisons. No new screenshots were supplied. Compare the existing Sales guide to the actual workflow at the end. The packet drift check passed for PLAN-00 and all seven phase packets.

## Dependency-ordered review slices and impact map

Apply the following general review steps across the business slices. Each row
names a concrete Sales check and the expected evidence for final reconciliation.

| General check | Planned Sales evidence and acceptance criterion |
|---|---|
| Settings inputs and outputs (Master4 D4-28) | Trace Common tax and numbering settings from saved property to actual quotation/agreement reader. Check defaults, failed reads, draft versus historical values and downstream effects. Identify settings saved without a proven consumer. Use the settings-by-screen references as entry points. |
| Process, state and human approval (Master4) | Label quotation linkage as optional for direct agreements and guarded when linked. Record legal operational transitions separately from internal approval and customer acceptance. For each registered document trace blocking versus tracking approval, assignees, status/history and reversal eligibility. Compare screen actions with server decisions. |
| Authorization scenarios (Master4/5/7) | Follow view-only, transacting and out-of-branch users through direct navigation, lookup, export and embedded receipt. Trace denial after confirmation and loss of access during a write. Reconcile every affected branch, document ID and returned result with server scope. |
| Shared controls and editing (UI13/14/19/21/22/28/29) | Recheck Fleet document/warranty Add actions and upload cleanup. Verify quotation tabs, agreement Units tab, totals placement, invalid-tab focus, preserved draft, clear-on-edit feedback and print coverage against the accepted [Fleet](SALES_FLEET_REVIEW_EVIDENCE.md), [quotation](SALES_QUOTATION_REVIEW_EVIDENCE.md) and [agreement](SALES_AGREEMENT_REVIEW_EVIDENCE.md) amendments. Compare layout in empty/loading/error states, keyboard, RTL, themes and responsive behavior by source. |
| Lists, data contracts and reporting (Master4/7) | Compare grid field order/types to list DTOs, URL filter/defaults to server allow-lists, counts to pager and export population. Compare editable inputs, saved child IDs, omitted rows, computed fields, duplicate keys and delete dependencies to the actual request, mapping and EF constraint. |
| Performance, loading and cache (Master5 topic 05/02) | Record View, Create, Edit and Delete independently where supported, including edit load versus save and post-write refresh. Trace blocking requests, bounded queries, repeated loads and index predicates/costs. Name the visible loading/error owner and the cache lifecycle of every read. DueInstallments needs search/paging/export checks; write timings do not apply to this report. Runtime and SQL measurements stay pending. |
| Overrides, forwarding and shared owners (Master5 topic 05/03) | Inventory in-scope service/controller overrides and UI wrappers. Record member, base/shared behavior, caller and Keep/Simplify/Remove rationale. Report a checked empty inventory where appropriate. |
| Data and handoff (Master5/7) | Use the readiness and verification tables below per screen. Trace each discrepancy to its writer, distinguish historical data from recurring defects, and record retention/correction and fresh verification for direct consumers. Reconcile the bilingual guide, action history where supported and evidence status for each scenario. |

| Slice and dependency | Data entry or producing owner → consumer | Review evidence required |
|---|---|---|
| 1. Prerequisites and Fleet | Customer, company/branch, user rights, currency, tax, posting period/accounts and series → Fleet, quotation and agreement. Equipment and asset/depreciation → sale inventory | Map required vs defaulted inputs and where the user fixes a missing value. Follow trade stock and returned used fleet separately. Trace identity, active rental custody, asset selection, preview/confirm, journal and carrying cost including a verified zero value. |
| 2. Quotation, after prerequisites | Customer, dates, model/quantity, price, discount, deposit and installments → internal approval → customer acceptance → agreement or deposit receipt | Trace save/edit, rounding, approval actors, rejection/reason, expiry, access and repeat conversion. Distinguish acceptance from receipt approval. |
| 3. Agreement, after Fleet and optionally quotation | Accepted offer or direct entry → actual unit IDs, serials, price, historical branch, reservation, contract totals and schedule | Reconcile models to selected units and the sum of scheduled amounts to contract total. Check unavailable units, competing reservations, repeat requests, financial-field locks and release on permitted cancellation. |
| 4. Billing and handover, after agreement | Agreement → invoice and branch allocations → customer debit, revenue, VAT, unit cost and stock → eligible units → sales delivery notes | Compare amount-only, selected-unit and final billing. Verify fixed net/tax/total, remaining VAT, branch budgets and once-only unit cost. Verify partial and full delivery, one note per unit, duplicate and ineligible delivery rejection, atomic failure. |
| 5. Collection and due report, branches from slices 2–3 | Quotation deposit and agreement receipt → approval and effective journal → agreement schedule → DueInstallments | Trace before-invoice and after-delivery collection, partial payment, pending/rejected/voided receipts, linked customer debit lines and excess/duplicate attempts. Compare due dates, overdue days, page rows, filtered totals and all-pages export against the same agreement. Separate receipt reservation from paid amount. |
| 6. Closure and corrections, after billing, handover and collection | Delivered units, source invoices and effective receipts → close guard → correction, changed balance and applicable reopen | Compare document, unit, schedule, customer and branch balances. Trace incomplete delivery, residual balance, cancelled receipt, unapproval and the permitted pre-/post-invoice correction route. Record exactly what reopens and who can act. |
| 7. Reconciliation, after slices 1–6 | Five menu entries, related API/EF writers and readers → evidence matrix and owner report | Map each scenario to route, permission, API, service and persisted effect. Compare the bilingual guide to reachable actions. Rank findings by impact, provide file/line, affected scenario and recommended owner. List unexecuted checks separately. |

Phase 0 establishes evidence and prerequisites. Phase 1 reconciles existing domain/API contracts. Phases 2 and 3 compare list/report reads and detail/write paths to those contracts. Phase 4 covers stateful actions, phase 5 route wiring and integrations, and phase 6 the cross-document reconciliation. These are review slices only.

## Screen and data readiness, retention and correction

| Screen | Required scenario data and comparison |
|---|---|
| Fleet | Free trade unit with positive cost, returned rental unit with traceable asset and depreciation, unit still in custody. Compare availability, preparation snapshot, unit status and stock journal. |
| Quotation | Customer with currency, valid/expired offer, at least two units of one or more models. Compare accepted prices, quantities and terms to the resulting agreement. |
| Agreement | Direct and quotation-linked agreements, two units in different branches, an installment remainder and a prior deposit. Reconcile IDs, immutable branch snapshots, duplicates, journal allocations, costs, receipts and delivery notes. |
| Due installments | One overdue and one future row, partial approved payment, pending or voided payment, multiple pages. Compare totals, dates and balances across report, agreement and output. |
| Guide | Compare both languages to the supported route, permission and state for each action. No persisted business data required. |

Live data readiness is unverified. Inspect definitions, constraints, migrations and scoped test fixtures as source. Classify evidence as historical experimental data, current write gap, unverified, or no finding. Retain posted history and saved financial snapshots. For a discrepancy identify the producing writer and the exact affected record class and propose a bounded correction with before/after checks. Database repair, backfill and compatibility code are outside this review.

## Target contracts and ambiguity register

| Owner | Rule to reconcile | Status and evidence to obtain |
|---|---|---|
| Equipment preparation and agreement | Explicit unit/asset identity, carrying value, reservation, sale and handover eligibility | Contracted. Compare persisted identity and transitions to server guards and actions. |
| Sales billing | Fixed accepted net, VAT and total, exact final-stage residual, immutable branch allocation, unit cost posted once | Contracted in the financial amendments. Compare agreement, invoice, line allocations and journals. |
| Receipts and close | Effective posted collection, receipt capacity, precise source of allocated customer debit, closure and reopening after correction | Single-agreement collection is contracted. Cross-branch application of an advance is a distinct policy question in the branch reconciliation. Check for a later decision and trace current behavior before recommending any change. |
| Permissions, API and UI | Required grants, tenant/branch, request and response IDs, eligibility, failure response, routing and refresh | Compare each route/action to its controller, service, scoped data and UI consumer. In particular, a new embedded receipt starts with its own empty identity and the agreement context. |
| Report and output | Same filter scope, eligible installment population and money precision for rows, aggregates, print/export where offered | Compare DueInstallments, agreement schedule and output owners, including an empty result and more than one page. |

Check list columns against list DTOs, filter/default ownership, editor validation, lookup/cache lifetime, page versus dialog loading, keyboard/RTL and translations, and view/create/edit/delete query shape where applicable. Inspect unnecessary overrides and forwarding methods against their base implementation and callers (Master5 topic 05/03). Record actual differences and file/line evidence. No runtime performance claim from source.

## Gap decisions, options and owner decisions

Keep current domain owners and frozen decisions as the baseline. Extend the evidence matrix to cover each linked producer/consumer. Create the review report and scenario reconciliation. Classify Refactor, Replace and Remove only as future recommendations if the review identifies a specific defect or redundant owner. No application change is selected.

Use one real workflow across modules for the audit, with one trace per sale and per unit. Reviewing isolated screens alone cannot reconcile a payment or a delivered unit back to its sale. Live acceptance adds evidence of actual posting and UI behavior and would require a separate request. The immediate owner decision is approval of the review scope. A financial-policy decision is needed only where the latest accepted contracts and current source leave an actual unresolved case, such as an advance spanning branches.

## Migration, verification and rollback

No migration, rollout, backfill or application rollback applies to a plan or source review. Record any later schema dependency, actual migration presence and affected consumers without inferring deployment from source. A documentation correction is recoverable by amending its scoped review entry.

| Acceptance case | Source verification and exit condition |
|---|---|
| Ordinary sale | Trace from entry to close, join each document by ID and reconcile billed, delivered, collected and outstanding values independently. |
| Staged, multi-branch sale | Two units and different branches, amount-only stage, selected-unit stage and final balance. Sum saved net/tax/total to agreement, check per-unit cost once, no premature delivery and no duplicate handover. |
| Exception and correction | Trace rejection/expiry, conflicting reservation, repeated invoice/delivery, failed posting and closed period, unauthorized branch, residual balance and receipt reversal. Identify guard, response and persisted/unchanged side effects for each. |
| Final handoff | Classify each link as confirmed, partial, missing, conflicting, excluded or pending runtime. Report severity, evidence, business impact and exact unresolved decision. List automated test coverage found by inspection separately from executed checks. |

Approval begins the source review. Build, tests, lint, browser, actual database posting and end-to-end execution were not part of planning. Runtime acceptance would use the same cases in an identified test environment with authorized actors and independent journal/balance observations.
