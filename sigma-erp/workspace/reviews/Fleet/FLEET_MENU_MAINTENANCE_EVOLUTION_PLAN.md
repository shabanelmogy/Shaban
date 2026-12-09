# Fleet sidebar review plan

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Date and scope | 2026-12-06. Tier L, plan for a source-only review of the Sigma Fleet sidebar and its direct workflows. |

## Outcome, scope and baseline

Give the owner one row per actual Sigma Fleet entry showing who can open it, what can be completed, which server operation supplies or persists the result, and which screen or report consumes it. Start at the authenticated sidebar; follow direct links to a terminal record, output, rejection or evidenced dependency boundary. Include Sigma-only entries. Track reference-only entries separately. Sales > Fleet (equipment and sale preparation) has a separate frozen scope. Other modules enter the review only at a verified handoff. No implementation or application inspection took place in preparing this plan.

## Existing state and reference evidence

Read the workspace rules, Master1 review-planning guidance, UI screen catalog, Sigma screen skill, Superpowers entry guidance, PLAN-00, the Speed and Odoo reference indexes and the Fleet sidebar inventory. The recipe check returned OK for all eight packets. Read the historical Fleet evolution baseline, catalog/report excerpts and the scope of the access contracts for alerts, definitions and Sales Fleet. The October baseline describes preventive service, bookings, logs and accident reporting, and raises questions about external producers. Treat these as leads to recheck. The similarly named full-stack review covers Sales Fleet. No current module-wide screen count, finding, measurement or production behavior is asserted here.

Evidence sequence for the review:

1. Read chapter 9 of the 2026-10-27 Speed analysis guide and the original screen explanations it cites.
2. Inspect the 2026-10-28 Fleet sidebar screen files separately and follow their linked route/controller, dialog, service and output evidence. Record fields, default order, filters, states, actions and downstream results. Record a reference gap when the evidence ends.
3. Consult the pinned Odoo 19.0 Fleet documents for unresolved questions only (vehicle, odometer, service, accident or cost). Compare with actual Sigma source, frozen contracts, settings dependencies and the bilingual Fleet guide. Classify coverage as matched, partial, missing, decision-blocked or owner-excluded. A reference action alone cannot establish a Sigma grant, financial effect or integration.

## Screen inventory and readiness

The following are the 18 **Speed reference entries**. During discovery, enumerate the Sigma sidebar independently, including conditional entries; map aliases, shared routes, hidden-by-permission cases, extra entries and reference gaps. Select the canonical UI shape and backend pattern for each actual route after tracing it. Historical examples are the routed service-definition editor and the daily service report.

| Reference screens | Journey and evidence to collect | Representative data or acceptance case |
|---|---|---|
| Vehicles, Vehicle Types, Source Codes, Vehicle QR labels | Follow definitions into a vehicle record and from a selected vehicle into label output. Trace list/detail projections, lookup sources, identifiers, validations, and print selection. | A vehicle with an allowed branch, type and source, bilingual labels; empty selection, another branch and denied output where applicable. |
| Service Items, Services, Alerts, Service Bookings, Service Log, Daily Service Logs | Follow item and threshold into due work, booking transitions, performed service and dated output. Identify which links are enforced, optional or operational advice. Reconcile report date, counts and amounts to the actual producing records. | A dated threshold and mileage case, an eligible and ineligible vehicle, a booking in each supported state, a completed log and an empty day; check repeated action and denied access. |
| Repair Vehicle Damages, Repaired Damages History, Accidents, Repeated Accidents | Trace the incident, vehicle, damage, any repair writer, history read and repeat-report grouping. Determine who owns each status and any charge. | Incident and repeat incident on one vehicle, unrepaired/repaired cases where supported, and a vehicle with no incidents. |
| Download/Process Fines, Download/Process Tolls, Download/Process Darb Tolls, Vehicles Tracker | Identify each provider, request and data owner independently; look for ingestion, deduplication, failure/retry, last update and branch/tenant scope. | Valid, duplicate and rejected inputs or a stale/missing location when a real producer exists. Record an unavailable producer explicitly. |

## Data readiness, retention and correction

For each Sigma entry record the minimum linked records, language, date, branch, mileage, amount and state needed for its success and failure cases. Separate a missing fixture from an old experimental anomaly and a defect reproducible through a current writer. Retain valid rows; for a confirmed writer gap identify the owning invariant first. Propose bounded correction of demonstrably invalid experimental rows only with exact target, selection criteria, affected links/counts, before/after checks and a recovery method. Data readiness is unverified in this handoff.

## Impact map and target contracts

Trace sidebar/permission tree → route and guards → actual component and Angular service → endpoint, grant and branch/tenant filter → domain writer or query → persistence → consuming screen, report, print/export or guide. Record settings consumed/produced, defaults, failed reads, document links, approvals and legal transitions per screen. Follow Workshop, Rental or Finance only to the directly evidenced producer/consumer. Determine whether a recorded amount has a downstream accounting owner before attributing a journal, invoice or liability.

Capture columns beside ListVM properties, filters/order/count and export scope; detail fields and child identity beside write DTO, validation and transaction; permitted actions beside state, permission, retry/concurrency and failure outcome. Reconcile units, rounding and money to their owners. Check route/providers, direct navigation, permission changes mid-session, shared lookup/cache ownership, invalidation, cancellation and a single visible loading indicator. Cover draft exit, empty/error/retry states, keyboard/focus, EN/AR, RTL, themes and responsive layout. Record what each frozen contract covers. New contracts await findings and an implementation decision.

## Ambiguity, options and decision review

| Question at planning time | Status | Evidence or decision needed |
|---|---|---|
| Which Fleet does the request cover? | Derived | Plan assumes the Fleet sidebar module. The sales equipment list has its own access contract. |
| Which current routes correspond to the 18 reference entries? | Uncertain | Compare Sigma menu nodes, permissions, route imports and handlers, including Sigma-only entries. |
| Does booking closure require a service log? Who records a repair and consumes it? | Uncertain | Compare current writer guards, persisted links and history/report queries with the frozen feature contracts. |
| Which import/location producers exist? Does any charge create a downstream document? | Uncertain | Identify the actual service, payload, persistence, accounting consumer or approved exclusion. Business owner decides any unresolved policy. |

Record each resolved question as Confirmed or Derived with evidence; mark remaining ones Missing, Conflicting or Uncertain with the exact source or owner required. Preserve existing frozen decisions within their scope. For each evidenced gap compare Keep (contract met), Extend (existing owner lacks a needed operation), Refactor (same behavior has competing owners), Replace (owner cannot meet the contract), Create (required responsibility has no owner) or Remove (proven redundant or superseded). Compare effect on business outcomes, consumers, data and recovery, and record the reason and any owner decision. No fix category has been selected for a screen yet.

## Dependency order and verification

1. **Discovery (0).** Deliver the two-way menu crosswalk and the screen/evidence/readiness inventory. Every entry receives a disposition.
2. **Domain and API (1).** Identify actual owners, invariants, grants, reads/writes and unresolved business decisions. Record the dependency boundary for blocked rows.
3. **Reads and editors (2–3).** Reconcile grids, filters, counts, reports, print/export and supported create/view/edit paths against their server contracts. For View/Create/Edit/Delete where supported, trace blocking requests and queries separately. Compare overrides and forwarding methods to their base and callers; record keep/simplify/remove or a checked empty inventory. Require query and measurement evidence for an index or speed claim.
4. **Actions and integration (4–5).** Trace eligible/denied transitions, failure, retry, reversal where supported, and the resulting persisted/read-side effects. Reconcile navigation, loading, cancellation, access and external boundaries.
5. **Reconciliation (6).** Report findings by severity with file/line evidence, operator impact, affected contracts, guide coverage and remaining owner decisions. State source conclusions separately from pending visual, runtime, SQL timing and data checks.

## Migration, verification boundary, rollback and open decisions

No schema, API rollout, backfill or rollback operation applies to a plan or source-only review. A later fix affecting persistence needs its own scoped migration/defaults, clean-start data rules, consumer order and recovery checks; no compatibility path for obsolete experimental rows. Scope automated regression cases to confirmed fixes if implementation is later requested. Runtime acceptance would exercise a permitted and denied user, affected branches, failure/retry, output completeness and supported reversals. This handoff ran the packet drift check only as a project check, with document verification separate. No application build, tests, lint, browser, external provider or database execution. The immediate owner decision is whether to start the proposed review. Business questions above can be investigated without deciding them up front.
