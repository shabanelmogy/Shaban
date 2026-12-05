| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

# Staff module full-stack review plan

2026-12-02. Tier L. The owner selected the Angular folder `src/app/modules/Staff` and the backend serving it. This freezes the review scope and sequence only. Deliver the plan first. The later review produces source findings and documentation drift.

## Current state, scope and impact map

Seven route files and seven business entries in the Staff sidebar match the following inventory. The sidebar also links to the module user guide. Angular paths below are relative to the selected folder. Trace each request through its real controller, service, DTO, mapping, validation, EF query or write, then back to its consumer.

| Screen or dependency | Producer and consumers | Contract and data to reconcile |
|---|---|---|
| Staff | Staff list, step editor, salary action → StaffController, StaffService, StaffProfiler and private media owner | UI03 and BE14. Compare list fields to columns, search, inactive filter and full export. Check five steps, child identity, delete references, date equality, pay revision versus initial pay, document ownership and report destination. |
| designations | List and modal → StaffDesignationController and StaffDesignationService → staff lookup consumers | UI01 and BE13. Check category labels, hourly rate, action grants, references on deletion and refresh of consumed options. |
| alerts | Read grid → Staff/Alerts and Staff/GetSelect | Check document expiry/status, date boundaries, filter and paging keys, displayed count, order and all-page export. |
| StaffDutySchedule | Monthly editor → Staff/DutySchedule → attendance and direct payroll consumers | Operational collection. Check selected employee/month/branch, saved shift identity, changed days and explicit clearing, historical branch access and failed saves. |
| StaffOverTime | Monthly editor → Staff/Overtime → overtime policy and direct payroll consumers | Operational collection. Check options vs filtered reads, editable minutes, server-owned rates/amounts, per-row branch rules, sparse save and actions under the latest contract. |
| StaffStatementOfAccount | Report and allocation dialog → Staff/Statement, SubLedgers, Allocation → constrained journal writer | UI07/BE17 read plus transactional allocation. Reconcile date cutoff, posted/voided lines, opening and running balance, source capacity and duplicate requests. Check whole-report print and selected-section export against grants. |
| StaffBalancesSummary | Report → Staff/BalancesSummary → statement drill-down | UI07/BE17. Compare applied filters, response scope, count/total, paging, drill-down identifiers and report permissions. |
| StaffProfile and shared | StaffProfile lookup service → StaffProfileController/service. Shared staff-statement-view → report consumers | Verify actual service use, shared formatting and parity between visible sections and output. These folders have no independent route. |

Include directly consumed settings, route guards, sidebar metadata, guide, import, media, attendance, payroll and journal code only where an in-scope flow reaches them. The HRM timesheet and staff roles, payroll screens and standalone staff performance report are outside the screen inventory. The October module review included the HRM timesheet. The owner's folder boundary supersedes that earlier inventory for this review.

## Reference evidence and screen readiness

Read for planning: workspace workflow and screen skill, screen catalog and backend pattern selection, PLAN-00, selected Staff review sections, record/bank/operations/report and access contract evidence, Speed entry and Staff screen map, current route/service inventory and selected endpoint declarations. The packet drift check passed for PLAN-00 and phases 00–06. No screenshots were supplied this round.

During review, read the relevant 27 October Speed guide and original explanations for each screen. Independently trace the 28 October sidebar route, template, controllers and service calls for the seven entries under `references/speed-analysis/2026-10-28/sidebar/06-staff/`. Use the pinned Odoo material only for an identified residual gap. Record matched, partial, missing, blocked or excluded with evidence for fields, defaults, ordering, actions and outputs. Check canonical shape references (IndividualPartner steps, Job list, shared collection/editor owners, TrialBalance and CustomerStatement). Compare actual wiring with frozen Staff decisions, later authorization contracts and current source. Record source drift separately from required behavior.

## Override and forwarding method review

Owner addition, 2026-12-02. Apply Master4's override-justification contract and Master5 topic 05/03. Inventory overrides and pass-through methods in the scoped Angular components/services and the .NET controllers/services serving the seven screens. Trace each member to its callers and the actual inherited or shared implementation, including hooks invoked by that implementation.

Record one row per method: member and file/line, base or shared member, callers, observable difference, evidence and disposition. **Keep** a required difference and identify what the caller would lose (for example a denied inherited action). **Simplify** a necessary override that repeats a check or query and identify the owner that should do it once. **Remove** a redundant method only when the inherited path preserves the contract and any caller adaptation is known. Compare tenant/branch access, validation, locking, response/error shapes, paging, request context and cache invalidation as applicable. Record unverified differences and any checked scope with zero candidates.

## Per-screen data correction and retention plan

| Screen and demo scenario | Data to inspect | Correction or retention criterion |
|---|---|---|
| Staff: open and edit an employee with related rows | Employment dates, parent/child identities, displayed names, bank rows and private document ownership | Preserve valid same-day confirmation and optional empty collections. Propose relinking only with verified ownership in the same subscription. |
| Designations: select a designation and display its saved rate | Referenced designation ID, translated label, category and hourly rate | Trace missing labels to the reader, lookup or stored reference. Use a verified reference for repair and retain legitimate historical references. |
| Alerts: find a document due to expire | Employee/document link, stored expiry date, report cutoff and status | Reconcile the source date and report filter. Correct the stored date only against a verified reference. |
| Duty schedule: load a month, change one day and clear another | Employee/day/branch identity, shift, time pairs and unchanged days | Distinguish missing, cleared and duplicated rows using the write contract. Check attendance and payroll dependencies before proposing consolidation. |
| Overtime: load a month and reconcile its amount | Changed minutes, effective rate, saved snapshot and branch for each day | Preserve valid historical rates. Check processed payroll references and reconcile amounts before proposing a row correction. |
| Staff statement: reconcile a movement and its allocation | Posted/voided state, cutoff, account, source and target links, capacity and running balance | Trace the journal and allocation writer. Retain ambiguous links for decision. Reconcile retained movements and balances on both sides of a proposed repair. |
| Balances summary: open an employee total and drill into the statement | Employee, filters, effective report scope, currency where applicable, total and underlying movements | Compare both outputs under equivalent scope. Locate any difference in the reader, writer or stored data before choosing a correction. |

Stored data is unverified at planning. In the review, record one entry per screen and affected list, form, lookup or action. Record the scenario, source writer (including import when applicable), row history and deployment evidence, then classify it as legacy data, current write gap, unverified or no finding. Distinguish a read/display defect from a persisted-row defect. Record a retention rule or bounded correction, any missing reference or owner decision and the expected post-check.

For a later authorized correction, identify the verified Sigma development/test target, subscription and row selection. Capture before counts, links, displayed values and applicable financial totals. Repair from verified references, or seed fictional demo data if a scenario needs it. Consider removal of an unrepairable experimental movement only after verifying dependencies, allocations and accounting effects. Document recovery, repeat the same checks after correction and verify unaffected rows and balances. Track prevention separately: correct a confirmed recurring defect in its owning writer and specify a focused regression check. No data mutation is part of the plan delivery.

## Ambiguity register and owner decisions

- Confirmed scope: seven business screens plus two supporting folders. The historical eight-family manifest has a different boundary.
- Confirmed precedence: later access contracts govern historical authentication-only descriptions. For each action, record the current contract, server enforcement and visible behavior, including report, export and print eligibility per screen.
- Historical accounting question: the older backend freeze records original advance-tax invoice linkage versus aggregate partner advances. Recheck current writer, stable persisted links and later decisions before carrying this forward. If genuinely unresolved, identify the missing policy and its affected allocation rows for the owner. Never infer the link from notes.
- Historical schema and performance claims: inspect current EF configuration, migration chain and any dated target evidence before reporting bank-account or overtime schema work as outstanding. Actual deployment and measured SQL performance require independent evidence.
- No open decision prevents beginning the read-only audit.

## Gap and option decisions

Keep the existing frozen business contracts, shared UI owners, effective-date/financial policies and producer ownership as the comparison baseline. Extend the coverage tables to include all seven screens and their directly used dependencies. Create the review plan and compact current-state pointer. Refactor, Replace and Remove are deferred dispositions for individual evidenced findings. Where the source differs, compare keeping a documented exception with correcting the owning implementation. State the benefit, affected consumers, data risk and decision owner. A full HRM/payroll review exceeds the selected folder boundary.

## Target contracts and verification criteria

For each screen produce a field-to-DTO matrix, filter/sort/count/default-order and output contract, action and permission matrix, and the dependencies/settings actually consumed. Compare request, response, nullable/omitted/empty semantics and error feedback in both directions. Record child and tenant identity, allowed state transitions, precision, transaction and concurrency guarantees. Verify route lifetime, request cancellation, lookup cache ownership, loading/error/retry, dirty drafts and session changes. Check bilingual guide coverage, translations, RTL, themes, keyboard/focus, responsive layout and scroll from source. Record read/write query paths, unnecessary round trips, projection and filtering by operation. Separate source costs from measured timings.

## Migration, compatibility and rollback

The review changes documentation only. No release, schema change, migration, backfill or runtime rollback is scheduled. Preserve existing frozen handoffs. Correct a mistaken finding through its dated evidence entry. If a later fix affects storage, document the exact model delta, affected rows/consumers, deployment order, recovery and verification before proposing implementation.

## Dependency-ordered slices

1. Phase 00: map seven reachable screens, two support folders, applicable Speed evidence and direct dependencies. Deliver the manifest and coverage table.
2. Phase 01: trace API, data, settings, financial and access owners. Deliver the contract matrix and ambiguity register before evaluating dependent UI behavior.
   Start the per-screen data register and inventory backend overrides and forwarding methods against their base implementations.
3. Phases 02–03: reconcile lists/reports, then record editors, monthly calendars, lookups and payloads. Deliver column-to-model and field-to-writer comparisons.
   Trace frontend overrides and forwarders, and reconcile each data scenario with its actual readers and writers.
4. Phase 04: verify existing actions including deletion, salary revision, financial allocation and gated monthly writes. Capture success, rejection, concurrency and atomicity evidence.
5. Phases 05–06: reconcile routes, permissions, outputs, guide and shared owners. Report prioritized findings with file/line, governing rule, user impact and correction scope. Mark verified matches and unresolved evidence per screen.
   Deliver the override decisions and the per-screen data correction/retention register, distinguishing proposed repairs, measured evidence and pending verification.

## Verification and handoff

Review source and scoped differences in the owning frontend, backend and documentation repositories. Separate evidence for current source, tests present, checks actually executed and pending owner acceptance. Useful later runtime cases include salary revision with restricted grants, monthly edits across a branch change, allocation with insufficient balance and an export spanning multiple pages. Build, test, lint, browser, database and SQL measurements are outside this plan delivery. No implementation slice is authorized here.
