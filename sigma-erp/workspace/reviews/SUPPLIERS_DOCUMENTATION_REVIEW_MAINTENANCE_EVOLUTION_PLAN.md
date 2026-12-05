| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-02 |
| Deliverable | Plan for a source-only review. Findings and runtime acceptance are pending. |

# Suppliers documentation review plan

## Outcome, scope and exclusions

Review the four entries of the Suppliers module against current Sigma books and effective feature contracts. Tier L covers one complete module with three related reports. Trace directly consumed shared controls, reference data, access, account mapping and journal/allocation readers. Purchasing documents, supplier imports, posting, account settings and other modules enter the evidence only at an actual dependency. The review delivers findings with severity, source location, owning rule and user impact. Source edits, schema changes, builds, tests, lint, browser and database execution are outside this review.

## Current inventory and impact map

Current entry points are the four lazy imports in `SiGmaAngularFrontEnd/src/app/pages/routing.ts`, the four feature folders in `src/app/modules/Suppliers`, `SigmaBackend/SiGma.ServerAPI/Controller/SupplierController.cs` and `SiGma.Business/Services/Suppliers/SupplierProfiles/SupplierService.cs`. This is a planning inventory. Test actual behavior during the source review. No dedicated Suppliers current-state artifact was found.

| Screen and shape | Producer to consumer | Contract and review risk |
|---|---|---|
| Supplier, UI 01 / BE 1 with one owned address | Entity/config, write models, mapper and service → API → list, dialog and direct lookup consumers | Compare grid number, name, primary phone, website and email with ListVM plus identity. Trace search, sort, paging, complete export, detail loading, VAT/TRN uniqueness, address ownership, referenced-delete refusal and lookup invalidation. |
| Statement, UI 07 / BE 5 | Posted payable journal lines and allocations → Statement → full page and shared statement presentation | Distinguish opening, selected-period closing, current through server today and outstanding at the selected end date. Reconcile both sections, filters, signs, totals and the dated hint in both consumers. |
| Balances summary, UI 07 / BE 5 | BalancesSummary → filtered list, total, print/export and statement dialog | Trace branch and supplier filters, signed inclusive amount bounds before count/total/paging, and the applied supplier and period into drill-down. |
| Payable age analysis, UI 07 / BE 5 | PayableAgeAnalysis → buckets, total, print/export | Trace as-of cutoff, opposite-side allocations, seven buckets, effective custom boundaries and labels. Verify algebraic sum of buckets equals balance and allocations are counted once. |

## Reference evidence and screen readiness

Read for planning: workflow core, artifact and packet routing, PLAN-00, UI shape catalog and screens 01/07, backend pattern index, Suppliers frozen handoff including amendments, amount-range freeze, relevant sections of the full-stack review, Speed index and dated supplier sidebar map. The read-only packet drift check passed for PLAN-00 and phases 00–06. The October plan remains a historical implementation record.

Review evidence order:

1. Speed analysis guide (2026-10-27), chapter 8 and applicable original explanations from the local catalog, including S200/S278 for the supplier profile, S230 for numbering and S277 for balances.
2. Separately trace each screen in `references/speed-analysis/2026-10-28/sidebar/05-suppliers/screens` to its dated routes, templates, controllers, dialogs and service calls. Record each pertinent field, filter, action, order and output as matched, partial, missing, blocked or excluded against Sigma.
3. Consult the pinned Odoo accounting material only for a remaining functional question. Verify access, persistence and accounting rules against Sigma's own contracts and backend. No screenshots were supplied.
4. Use Workshop Job list and the shared editor for UI 01, shared report components and the customer statement reference for UI 07, and BE13/17 for CRUD/report boundaries. Trace route imports, current-session permissions and server enforcement, all settings dependencies, cache ownership/invalidation, loading/error/retry, stale request cancellation, shared overrides, bilingual guide, RTL, keyboard and themes. For performance record View/Create/Edit/Delete query paths and report query shape separately from measured durations.

## Review of overrides and forwarding methods

During the source review, inventory every method override and forwarding method in the four Suppliers screens, their Angular services and their directly related .NET controller and service. Include methods that delegate to a shared owner without an explicit `override` keyword. For each candidate, trace the actual callers, inherited or shared implementation, hooks and queries on the call path. Apply Master5 topic 05/03, “Review of overrides and forwarding methods”.

Record one row per method with its source location, base or shared member, caller, observable difference, evidence and decision:

- **Keep** when the supplier contract requires specific behavior. Name what the caller would lose.
- **Simplify** when the method is required but duplicates work on the same path, such as a lookup or validation. Identify the owner that should perform it once.
- **Remove** when the inherited or shared method preserves caller-visible behavior. Specify any caller adaptation and check tenant/branch access, permissions, validation, locking, paging, response and error handling, request context and cache invalidation where applicable.

If a difference remains unverified, record the missing evidence and defer the recommendation. If the inventory is empty, list the scope checked and record that no candidates were found.

## Data readiness, correction and retention

Database contents are unverified for all four screens. Use these cases as a future acceptance matrix. In the review, distinguish missing writer validation, missing evidence and an observed bad row.

| Screen | Evidence to reconcile | Correction or retention rule |
|---|---|---|
| Supplier | Same-tenant duplicate VAT/TRN, foreign or deleted lookup, address owned by a different supplier, referenced deletion | Trace current guards and unique-key scope. Record writer or constraint gaps with their owner. |
| Statement | Posted versus draft/void/future entries, supplier and tenant isolation, partial settlement, missing payable mapping | Retain posted facts. Trace cutoff, eligibility and configured failure response. |
| Balances | Positive, negative, zero and equal bounds, branch scope, more than 200 suppliers | Match rows, count, total and outputs to the same filtered population. Preserve journals. |
| Aging | Default/custom boundaries, exact boundary days, partial/full allocations and future allocations | Reconcile residuals at the cutoff. Record any difference at its reader or allocation owner. |

Any later correction needs an evidenced scope and the verified experimental target. Prefer correcting the writer or reader at its owner. No compatibility path for old experimental rows. No inferred data repair or rewrite of accounting history.

## Ambiguity register, options and decision review

| Question | Status and decision |
|---|---|
| One screen or the whole module? | Confirmed for this plan by the four live routes and the frozen Suppliers scope. An isolated profile review would miss the two statement consumers and the cross-report balance contracts. |
| Meaning of current balance and signed range | Confirmed by later frozen amendments. Use server today for current balance; use inclusive signed bounds for an explicit range. Preserve the documented API behavior when both bounds are absent and distinguish it from UI validation. |
| Payable account replaced or deactivated | Historical membership policy was open in the previous review. First trace current account-slot selection and look for a later explicit decision. If still unresolved, present the competing inclusion rules and affected totals to the accounting owner. Only that financial conclusion remains conditional. |
| Earlier findings | Revalidate F1–F3 against the later loading reconciliation. Recheck F4–F7 (discard ownership, account-slot selection, detail graph, aging query cost) against current source. No prior item is automatically a new defect. |

Selected option: one module review, with a separate evidence row per screen and shared checks at the producing owner. A purchasing-cycle audit would add unrelated writers and approvals. Expanding accounting membership requires a separate policy decision. No owner decision is needed to begin source review.

## Gap decisions and target contracts

**Keep** the frozen screen shapes, domain, endpoints, ownership and amendments as the comparison baseline. **Extend** the existing review evidence with current source locations and disposition of older findings. **Create** this planning record. **Refactor / Replace / Remove** have no approved source target in a review. Recommend any such action only after proving a specific discrepancy.

Compare list/add/update/detail models on both sides, including optional fields, error transport, currency/contact-group/country references and tenant/permission boundaries. Reconcile permission metadata with API enforcement, delete eligibility and dependent records. Verify monetary signs/precision, cutoff dates, full output with local paging, shared print/export, applied filter snapshots, route/interceptor behavior and failed or stale requests. The default UI page size in the amended contract is 15. The audit introduces no new contracts.

## Migration, compatibility and recovery

No migration, backfill, deployment or runtime rollback applies to a documentation review. Inspect the existing EF configuration and scoped migration evidence if a uniqueness or mapping claim depends on it. A later change affecting money, stored rows or an API consumer requires separate impact and recovery evidence before implementation. Keep historical frozen artifacts intact.

## Dependency-ordered review and verification

| Order | Work | Completion evidence |
|---|---|---|
| 1 — Phase 0 | Map reference evidence, screen readiness and dependencies | Four screen rows with evidence, gaps and explicit exclusions. |
| 2 — Phase 1 | Trace domain, DTO, mapping, permission and accounting producers against frozen decisions | Field and financial rules mapped to both contract and current source; isolate unresolved policy. |
| 3 — Phases 2–3 | Compare list/reports, totals and complete exports; trace detail, writes, lookups, validation and errors | Column-to-ListVM and filter matrices, payload mapping, report and screen-operation query evidence. |
| 4 — Phases 4–5 | Trace referenced deletion, modal lifecycle, drill-down, routes, permission changes, cache/loading and guide | Action eligibility and failure path on both layers; one visible loading owner per request; source reference for every shared owner. |
| 5 — Phase 6 | Reconcile both layers, the override and forwarding-method inventory, and prior findings with current source and book backlogs | Method-level decisions or explicit empty scope, prioritized source findings, superseded items, open decisions and owner checks. Review the scoped documentation diff. |

Runtime acceptance remains separate: CRUD including in-use deletion and concurrent duplicate entries, report cutoff and allocation fixtures, complete print/export across page boundaries, drill-down, access changes and narrow/RTL/dark layouts. For SQL performance, query shape is source evidence; duration and query plans require measurements. Record build, tests, lint, browser and data checks as unexecuted for this plan and source-only review.
