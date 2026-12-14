## 1. Governance and review principles

### Opening disclosure and reference sequence
Before investigating application source, give a short task-specific opening
scaled to the tier. **Tier S:** one line stating scope/mode, the owning block and
the verification boundary; name the references below only when the change
touches a screen contract. **Tiers M/L:** state the scope and authorization
mode, the Master Guide and applicable UI/backend books, and the following items
explicitly:

- **Speed guide and original explanations:** the relevant local chapter and
  screen explanations to inspect under Master2.
- **Speed code:** the dated sidebar/screen cycle and its linked controller,
  dialog and service evidence. Keep this a separate step from reading the guide.
- **Odoo documentation, when available:** identify the pinned local collection
  through `references/odoo-rental/README.md`; consult the relevant documents for
  scoped gaps or ambiguity remaining after Speed. State when no complementary
  source applies or is available, with the reason. Do not treat Odoo as an
  alternative starting point or expand scope to unrelated features.
- **Skills:** name the Sigma screen skill and relevant available process skills.
  Check Superpowers availability; when installed and its relevant skills are
  available, read and use them within the existing authorization. If unavailable
  or inapplicable, state that and the evidence or reason. A name in an instruction
  is not proof of installation, and absence from the session list alone does not
  prove absence from the machine. Do not install a skill as part of this check.
- **Verification boundary:** state source checks, applicable scoped local builds,
  and any separately authorized execution. Skills and reference documents grant
  no extra permission.

After scoped discovery, name the selected screen/backend shapes and exact
reference slices. Compare the Speed guide, Speed code and applicable Odoo
evidence with actual Sigma source, accepted contracts and its user guide before
changing or freezing contracts. Record matched, partial, missing, decision-blocked
and owner-excluded details under Master2/4/7. Distinguish intended reading from
completed reading; the handoff names sources actually read and availability gaps.
The opening is a concise disclosure, not a new approval or a separate plan
artifact. Keep tier S limited to its affected element.

### One feature, several review paths

A phase is a review boundary, not an independent feature. No phase result may
silently redefine a contract owned by another phase, and no individual phase
completion means the feature is complete.

Every feature review must have:

- one explicit scope;
- one Feature Review Manifest;
- one owner for each contract;
- one consumer list for each cross-phase contract;
- evidence for every implemented requirement;
- a final reconciliation pass.

### Review the path, not only the layer

Review end-to-end paths:

- Read path: filter control → Angular query → API binding → backend query →
  response wrapper → grid row → pager or export.
- Write path: editor mode → detail response → typed form → payload → backend
  validation → transaction or save → success/failure → close and refresh.
- Action path: visibility → actual authentication/authorization boundary and state checks → confirmation
  or typed input → execution → busy protection → result → recovery and refresh.

A component-only or service-only finding is incomplete when correctness depends
on another layer.

Inspect the mechanism that actually exists. Sigma currently has authentication
but no application permission mechanism (UI26); this path does not authorize
inventing one or treating a hidden control as secured.

### Business correctness first

> Owner rule: "In general, prefer what is correct for the business over what is easy or already exists." (Arabic original: "انا عايز بشكل عام تقديم الاصح فى البيزنس عن السهل او اللى موجود")

When a decision has a business- or accounting-correct answer and an easier one, the review
recommends and the implementation applies the **correct** one. The current code, the number
of documents that already behave one way, or a lower implementation cost are never the reason
for a rule: existing behaviour is evidence of what *is*, not of what is *right*. State the
business reasoning first; migration cost is a separate note. When correctness depends on law
or accounting treatment the reviewer cannot confirm (tax authority, auditor), say so and name
who must confirm, instead of defaulting to current behaviour. Example: VAT is rounded once per
tax rate on the document (D4-4), although most documents rounded per line.

### Experimental data and clean-start design
All current Sigma application data, including local and hosted development/test
databases, is experimental. This is a project-wide baseline, not a rule limited
to numeric values or permission fixtures. Prefer the correct business model,
required relationships and permission boundaries for a clean start. Do not add
compatibility paths, fallback behavior, parallel writers/readers or weakened
relationships/validation solely to preserve old experimental rows. Correct the
owning implementation and scoped data instead of carrying invalid experimental
records through a second application path.

When a correct change needs schema preparation, document the required migration
and clean-start steps under the scoped experimental migration rule. Scoped
experimental-data repair follows the standing permission below; do not invent
historical assignments or hide invalid records behind fallback calculations.
Preserve unrelated source work and data. If the owner later explicitly designates
a production environment, freeze its data-preservation requirements separately
before changing its data.

### Standing access to Sigma experimental databases
Within the requested Sigma task, agents may directly inspect/read and write the
project's experimental local or hosted development/test databases, including
scoped data repairs and deletion of experimental duplicates, without repeated
permission requests. This permission covers necessary in-scope database work;
it does not expand a review/plan into implementation or change the requested
feature scope. Experimental-data cleanup supports the correct clean-start model
instead of application compatibility paths for old experimental rows.

Before executing, confirm the actual server/database/environment and bound the
operation to the intended tenant, records and selection rule. Preserve financial
correctness, references, permissions and unrelated data. Record the actual
operation, affected row counts and resulting integrity checks under Master7;
distinguish executed changes from proposed commands and unresolved schema work.

This standing permission does not authorize production or out-of-project
databases, a full data reset or dropping a database. Scoped tests and lint follow
Master5; browser/application execution, commits, pushes and deployments retain
their existing authorization requirements. The rule adds no recurring approval step for the scoped
experimental-database operations it already authorizes.

### Required experimental migrations
An authorized Sigma implementation includes creating and applying its required
EF migration on the verified Sigma experimental database. Master7 owns target,
baseline, SQL review, scoped execution and result evidence. Keep unrelated
pending migrations outside the operation. Review-only, plan-only and
named-phase limits still apply. Production, out-of-project targets, full resets
and database drops retain their separate authorization boundaries.

### Proportional process
Apply [task mode and write limits](../workspace/.agents/SIGMA_WORKFLOW_RULES.md#2-task-modes-and-commands)
first. They govern every reference to recording, copying, updating or closing
an artifact, including templates, current-state files, the index and packets.
For chat-only work supply the applicable evidence inline. Never claim a file
or a persisted freeze exists when it does not.

| Tier | Scope | Evidence and storage |
|---|---|---|
| **S** | One isolated element or rule in one screen | Use a short reply with the affected check, evidence, decision and verification. For a fix include the scoped diff review. Record durable decisions or requested written results in the existing review where available. Otherwise a routine fix needs no file. No separate freeze or plan by default. |
| **M** | One existing screen or feature end to end | Use one review with the applicable contract freezes and reconciliation. Separate a contract only for an independent handoff. Add a plan when requested or required below. |
| **L** | New feature, module or shared change | Use the Maintenance / Evolution Plan and all applicable Master4 evidence. Link shared contracts and separate handoffs. A review inventories decisions and gaps without implementing them. |

When uncertain use the larger tier. Expand the affected checks and evidence
when scope grows. A local edit that changes shared behavior needs tier L.
Use the same evidence locations for Master2, Master4 and Master5 checks.
Explicit planning requests retain all applicable PLAN-00 sections regardless
of tier. An ordinary review opens with a scaled plan in the same review.

**Reading route.** Start with the affected operation and its active decisions
(companion §3). For screen/API work follow the [skill](../workspace/.agents/skills/sigma-screen-refactor/SKILL.md#1-select-the-route).
For S open the affected rule, direct dependencies and applicable Master2
evidence only. For M/L use the in-scope shapes, their common gates and
conditional topics. Backend-only work starts at the backend pattern, UI-only
work at the UI shape. Inspect the boundary consumed by the requested layer.
Expand reading across layers when a contract, dependency or unresolved fact
requires it. Surface out-of-scope effects without expanding write permission.
Reuse verified evidence for the same revision, scope and contract. Recheck
changed inputs, disagreements and gaps against the current source.

### Whole-application review order

The screen-by-screen review of the application follows this order. Each screen is reviewed once, against the books as they are when it is reached:

1. **Vouchers and journals first.** Payments (F1), receipts, credit and debit notes, deposits and card settlements, then the journal voucher screens. Use `reviews/JOURNAL_ENTRIES_DECISION_SHEET.md`.
2. **Sales and purchase documents.** Invoices, bills, purchase orders, GRNs, purchase returns and requests: screen type 08 or 02, VAT per tax rate (D4-4).
3. **Settings left outside `IServiceHelper`.** Cost Centers, API Key, Common, Document Number and Charge Settings.
4. **Operational modules, one module at a time.** Workshop (Job is the reference), Rental, Lease, Limousine, Transportation, Equipment Rental, Fleet, Customers and suppliers, Staff and HRM, Stock, Assets.
5. **Reports.** Within each module, after its documents.

**Per-screen checklist:**
1. Pick the screen type (`ui/screens/00-catalog.md`) and the tier (above).
2. Review the relevant analysis guide and original screen explanation under
   Master2's mandatory analysis-guide gate, including the applicable sidebar/code
   cycle slice; compare any existing Sigma source, contract and user-guide topic,
   record accepted/excluded evidence and gaps. Apply Master2's reference-product
   functional detail target and map the scoped reference details to actual
   Sigma coverage and remaining work.
3. Apply Master4's [screen dependencies and workflow check](04-required-decisions-artifacts-and-contract-invariants.md#screen-dependencies-and-workflow-d4-28).
4. Before authorized implementation, freeze the contracts the screen type and
   the discovered dependencies require.
5. Adopt every shared piece the type's blocks name (UI backlog 39 and 40, backend backlog 21–24), remove the feature copies and keep server-owned fields out of payloads (UI2).
6. Apply *Business correctness first* to every decision.
7. Record the review, with the owner-run checks.

### Planning a review

Start a review with its plan in the owner-facing response, scaled to the tier and
the requested phase. For a single element, identify its rule, evidence and check
in one line. For a screen, module or end-to-end cycle, use the following
coverage map alongside the business journey. Read the current owning sections,
routed topics and applicable feature amendments when selecting checks. The map
indexes those owners and also applies to features without sales or accounting.

| Plan the work | Owning guidance | Evidence to name in the plan |
|---|---|---|
| Bound the journey and establish the baseline | Master1–3, UI screen catalog, backend pattern catalog | First input, actors, screens/modes, upstream and downstream owners, terminal outcome, exclusions, contracts and reference sources read or still needed. |
| Trace dependencies, approvals and access for each screen | Master4 D4-24, 26–28 and three-layer model | Settings consumed and produced, defaults and failed reads, required/optional document links, legal state transitions, blocking or tracking approval, effective route/action/API grants and record/branch scope. |
| Plan the state machine and workflow check | [Master4 screen review procedure](04-required-decisions-artifacts-and-contract-invariants.md#recording-the-state-machine-and-workflow-in-a-screen-review) | Name the stateful screens, their independent axes and the action and downstream reader to trace. For a read-only surface identify whose state it displays. |
| Reconcile reads, writes and actions | Master4 decision and contract tables, applicable UI/backend blocks | Grid, filters, counts, detail, editable fields, child identity, validation, duplicates, deletion, concurrency, failure/retry and downstream effects. Include calculations, currency/tax, journals, allocations, reports and output where the workflow owns them. |
| Check the operator's path and the shared implementation | Master5, UI blocks routed by shape, backend pattern | Route to rendered screen and request handler, shared owners and local deviations, request/loading/error/cache lifecycle, draft exit, language, keyboard/focus, RTL and themes. |
| Review responsive behavior for every in-scope screen | [Master5 responsive gate](05-continuous-quality-gates.md#rtl-theme-and-responsive-behavior), [UI29 responsive matrix](../ui/29-verification-expectations.md#responsive-consistency-gate) | Name each screen and its applicable layouts, including lists, details, forms, dialogs and reports. Identify the shared and local layout rules, the supported widths and breakpoint intervals, and the evidence needed for source and visual checks. |
| Verify responsive filter layout | UI4 topic 04/01, UI20 and UI29 | Name the list and report filters. Check field and action order, wrapping, narrow-screen disclosure where applicable, and accessibility and RTL at representative widths. Identify the shared layout owner and the expected visual evidence. |
| Verify both dates of a period filter | UI17 topic 17/03, UI20 for reports | Check that the same range input shows both selected dates in full. Verify required/optional behaviour, defaults, month boundaries, Reset, invalid ranges and transport of both endpoints from the form to the query. |
| Review overrides and forwarding methods | Master5 topic 05/03 | Compare every in-scope override and forwarder with its inherited owner and callers. Record Keep, Simplify or Remove with evidence, or record the checked scope if it has none. Apply verified removals and simplifications in authorized implementation. |
| Plan operation performance | Master5 topic 05/02 | Separate View/Create/Edit/Delete traces where supported, blocking requests and queries, index evidence and pending measurements. |
| Establish screen data readiness and correction criteria | Master5 screen data readiness, Master1 experimental data | A realistic scenario per screen, necessary linked records, languages, states and amounts. Distinguish old data, current writer defects and unverified cases. Name retention/correction checks and permitted verification. |
| Reconcile and hand off | Master6–7 and the companion | Representative success, denial, failure and reversal scenarios, expected effects, evidence per producer/consumer, guide coverage, open decisions, verification boundaries and owner acceptance. |

**Build the plan from two inventories (tiers M/L).**

1. List the in-scope screens, modes, operations and handoffs in business order,
   from the first input to the requested endpoint. Use the scoped menu/routes,
   feature manifest and contracts. Mark any unconfirmed item and name the
   source that will settle it.
2. For each item, work through the map above, the selected UI/backend shapes
   and their routed topics, Master4 decisions, Master5 gates, Master7
   comparisons and feature contract amendments. Expand each applicable
   requirement into a check with its owning section, the evidence to inspect
   and the observable acceptance criterion. A shared row names all the
   screens it covers and the common owner and evidence.
3. Cross-check both inventories before presenting the plan. Every scoped item
   must have checks, and every requirement on its documented route must have
   a planned check or a reason it does not apply. If applicability depends on
   discovery, keep the item visible with the question, source and next check.
   Add newly discovered items to the same plan during review.

Make the extent of each check explicit. For overrides and forwarders, plan to
enumerate the members in the scoped owners and compare each with its base and
callers. For screen data, distinguish checking the current writer and reader
from checking stored rows. For the latter, specify the verified experimental
target and selection, the links, states or amounts to reconcile, or the evidence
still needed to identify the target. Examples illustrate acceptance criteria.
The plan must also name the full set to which each criterion applies.

Show the owner the ordered scope and coverage rows in the review plan.
Use one [review table](../recipe-system/templates/FEATURE-REVIEW-ARTIFACTS.template.md#review-plan)
through Master7. Fill the scope, owner, acceptance criterion and planned
evidence first, then add findings, action and verification in the same row.
Link existing detailed evidence. Preserve frozen plans and contracts by
referencing their check IDs from the active review.
Complete source-verifiable checks during the review. Record the exact blocker
and its effect for unresolved checks, including runtime or visual checks.
Follow the companion's command boundary. A plan-first request presents the
populated plan and the applicable PLAN-00 sections, then stops before the audit.

### Scope and change discipline

- Review only the requested feature and directly related contracts and wiring.
- Preserve unrelated user changes.
- Inspect approved references but do not modify them unless explicitly scoped.
- Implement confirmed changes when implementation is requested.
- Do not implement uncertain screenshot requirements or invent missing APIs.
- Name the exact unresolved contract and the source file or business decision
  needed to resolve it.
- Keep existing architecture and business behavior unless an authoritative rule
  or explicit requirement demands a scoped change.

### Maintenance and evolution planning before implementation

Use a **Maintenance / Evolution Plan** before implementation when work changes or
extends an existing business capability instead of merely completing an already
frozen feature contract. The plan is mandatory when any of these are true:

- the requested behavior crosses more than one established feature or module;
- current business logic is incomplete, ambiguous, contradictory, or spread
  across several writers/readers;
- the change introduces a new shared concept such as currency, tax, numbering,
  approvals, pricing, inventory valuation, posting, or another cross-cutting
  domain rule;
- persistence/schema, historical data, migration, compatibility, or rollout
  behavior may change;
- a shared Angular/.NET contract, interceptor, service, component, or report
  calculation must change for several consumers;
- there is a meaningful choice between extending the existing design, refactoring
  it, replacing it, or creating a missing capability.

The planning sequence is:

1. **Define the requested outcome and boundaries.** Record the business result,
   explicit non-goals, affected user roles/workflows, and why the change is needed.
2. **Audit the existing state end to end.** Trace current entities/configuration,
   writers, readers, calculations, endpoints, Angular consumers, reports,
   permissions, tenancy, integrations, migrations, and related documentation.
   Record what already works and what is only partial or legacy.
   Apply Master2's analysis-guide gate before selecting the target: read the
   relevant guide chapter and original screen explanation, record applicability
   and conflicts, and keep reference proposals distinct from Sigma contracts.
3. **Create a Logic Ambiguity Register.** Every unclear rule is marked Confirmed,
   Derived, Missing, Conflicting, or Uncertain with the source/owner needed to
   resolve it. Implementation must never silently choose an Uncertain rule.
4. **Build the impact map.** Identify producers, consumers, persisted data,
   calculations, shared contracts, reports, background/integration paths, and
   deployment/data-migration effects that can be changed by the new capability.
5. **Classify each gap.** For every affected area choose `Keep`, `Extend`,
   `Refactor`, `Replace`, `Create`, or `Remove`, with evidence and a reason. Do
   not create a parallel path when extending or correcting the existing owner is
   the cleaner contract.
6. **Compare viable design options.** Record the alternatives that materially
   differ, their effect on business correctness, maintainability, compatibility,
   migration/data risk, complexity, and future extension. Select the target only
   after the trade-offs are reviewable.
   When an option changes business semantics rather than implementation shape,
   present the alternatives and consequences to the business/system owner and
   record the explicit decision; technical reviewers must not choose that policy
   by convenience or convention.
7. **Freeze the target contracts.** Define domain ownership, invariants,
   persistence, calculations/precision/rounding, API contracts, failure behavior,
   authorization/tenancy, UI workflow, reporting effects, and integration
   boundaries. Reuse the existing canonical patterns for implementation shape.
8. **Define migration and compatibility.** State how existing records behave,
   default/backfill rules, schema/API compatibility, rollout order, and any
   owner-run migration or data-correction step. Never assume old data is safely
   compatible merely because new fields are nullable.
9. **Split implementation into dependency-ordered slices.** Map each slice to
   Phases 0–6 and the owning contracts. Earlier slices must establish contracts
   needed by later consumers; no phase may invent a missing upstream decision.
10. **Define verification before coding.** Specify source checks, tests, runtime
    journeys, browser/UI checks, data/migration verification, reconciliation, and
    rollback/recovery evidence appropriate to the risk.
11. **Freeze or block the plan.** A plan is `Frozen` only when all decisions needed
    for the first implementation slice are Confirmed/Derived and its downstream
    impact is understood. Otherwise mark it `Blocked` with the exact decision or
    evidence still required.

The plan must produce an Existing-State Inventory, Logic Ambiguity Register,
Impact Map, Gap Decision Table, Option/Decision Matrix, Target Contract, Migration
and Compatibility Plan, dependency-ordered Implementation Plan, Verification
Matrix, Decision Review record, and Open Decisions Register. The generated `PLAN-00-maintenance-evolution`
packet and `MAINTENANCE-EVOLUTION-ARTIFACT.template.md` provide the reusable
workflow and document shape.

**Cross-cutting example — introducing currencies.** The plan must first discover
what Sigma already assumes about amounts before deciding implementation: base,
transaction and reporting currency roles; where currency is stored today; rate
source/date/type; decimal precision and rounding owner; whether original and base
amounts are persisted or derived; posting and document immutability rules;
opening-balance/JV/customer/supplier/report impact; revaluation and gain/loss
scope when applicable; UI selection/display; and the migration/default for
existing records. These are questions to resolve from Sigma's actual business
contracts, not preselected answers.

### Ownership is mandatory

Every concern must have one primary phase owner. Other phases may consume or
verify the contract, but they must not create competing rules.

| Concern | Primary owner | Required consumers |
|---|---|---|
| Entity, invariants, persistence, endpoint | Phase 1 | Phases 2, 3, 4, 5, 6 |
| Filter keys, paging, sorting, ListVM | Phase 2 | Phases 1 and 6 |
| Detail/Add/Update contracts and Save | Phase 3 | Phases 1 and 6 |
| Domain transition lifecycle | Phase 4 | Owning UI phase, Phase 1, Phase 6 |
| Routes, providers, interceptors, event wiring | Phase 5 | Phases 2, 3, 4, 6 |
| Screenshot evidence and unresolved requirements | Phase 0 | Every later phase |
| Cross-phase consistency and final status | Phase 6 | All phases |

Unclear ownership is a defect. Resolve it before implementation continues.

---

