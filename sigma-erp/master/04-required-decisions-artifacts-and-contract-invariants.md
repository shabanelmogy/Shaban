## 4. Required decisions, artifacts, and contract invariants

### Feature Review Manifest

Apply [Master1's tiers and storage rules](01-governance-and-review-principles.md#proportional-process).
For detailed reviews use the applicable manifest fields below in the same record.

- feature name and requested outcome;
- source directories and directly related contracts;
- existing working-tree changes and their owner when known;
- screenshots, videos, notes, and evidence IDs;
- analysis-guide and original screen-explanation review (Master2): exact
  chapter/source IDs plus applicable dated sidebar/state/controller/service
  evidence, cycle/document links, Sigma comparison, accepted/excluded evidence
  and gaps, or a supported Not applicable outcome for the requested scope;
- selected UI shapes and backend pattern;
- approved reference per shape;
- routes and modes;
- endpoints and response wrappers;
- action inventory;
- known permission mechanism;
- the screen dependencies and workflow evidence required by D4-28;
- the [screen data readiness plan and evidence](05-continuous-quality-gates.md#screen-data-readiness-and-cleanup) for each in-scope screen;
- applicable phases and packets;
- explicit exclusions;
- unresolved requirements and required source of truth.

### Reference-cycle comparison (Master2)

Keep the applicable comparison in the existing feature review/plan before
freezing or changing contracts; tier S needs only the changed element. Trace only
the relevant document chain and mark linked work outside scope explicitly. No
new standalone artifact or imported reference-product contract is required.

| Cycle step/document or affected element | Sidebar/screen/state and dated source | Evidence kind and file:line/hash | Reference claim | Actual Sigma owner/contract/topic | Accepted / Excluded / Missing / Conflicting / Uncertain / Not applicable | Decision or gap and reason | Owning phase and final disposition |
|---|---|---|---|---|---|---|---|
| | | Documented / frontend declaration / inferred sequence / unknown server rule | | | | | |

Snapshot-local screen/controller/service IDs are navigation aids, not substitutes
for reading their source. A positive comparison does not authorize importing a
financial, authorization or API rule absent from the frozen Sigma contract.

Apply Master2's reference-product functional detail target.
Use the same review/plan to account for every relevant detail, at the requested
scope's granularity. Existing Sigma behavior is evidence of current coverage,
not a reason to discard a missing target capability. The owner must be able to
see what will reach equivalence and what still requires a decision:

| Reference field/group/filter/action/state/validation/link/charge/output | Dated source and evidence kind | Actual Sigma producer/consumer and guide | Coverage: matched / partial / missing / decision-blocked / owner-excluded | Required change or exact missing rule | Dependency-ordered slice / owner exclusion and reason | Final source disposition |
|---|---|---|---|---|---|---|
| | | | | | | |

These coverage labels supplement the contract-evidence statuses below; they do
not approve an unknown server or financial rule. Reuse existing rows when they
already contain these facts; no duplicate standalone artifact is required.

### Required decisions

Make every applicable decision before writing code. Record its evidence.

| # | Decision | Rule |
|---|---|---|
| 1 | Canonical reference | Select per UI or backend shape, never one reference per whole feature |
| 2 | Editor shape | UI block 13 decision rule (D4-2): fields only or one small child list without totals → modal; two or more collections, totals or posting → routed page. Then tabs/steps from the business groups, never field count |
| 3 | Route count | Routed editors have list/create/view/edit modes; dialog editors keep the list route only |
| 4 | Grid columns | Record the exact `DataTableColumn.field` order (with `type`), Actions first |
| 5 | ListVM scope | Displayed columns plus identity and real row-action state only |
| 6 | Add/Update scope | Client-editable inputs only; server-owned fields are excluded |
| 7 | Detail scope | Data rendered by the details UI only |
| 8 | Style ownership | Shared shell, components and global `--sigma-*` tokens own the look (UI blocks 1, 24); the feature keeps only its layout and real domain tokens; no cross-feature style dependency |
| 9 | Confirmation | Destructive or risky operations only |
| 10 | Dirty discard | Required for editable state; view and pristine state leave silently |
| 11 | Backend pattern | Choose the simplest valid pattern |
| 12 | Entity base class | Select the base matching persistence and subscription behavior |
| 13 | Duplicate key | Use the real business key, update excluding self, and a matching unique index |
| 14 | FK and delete checks | Record required references, branch view or transaction scope, and the coverage of inbound usage checks (BE8) |
| 15 | Filter contract | Documented keys (case-insensitive binding), clamped page size, `CountAsync` total; feature keys in `ApplyListFilters` |
| 16 | Translations | Matching keys in English and Arabic |
| 17 | Service registration | `providedIn: 'root'`; API URLs on `environment.baseUrl` (the one interceptor-enabled `HttpClient`, UI block 1) |
| 18 | Migration | Entity or EF changes require owner-run migration; reviewers never generate it automatically |
| 19 | Reference action coverage | Inventory every reference action and explicitly classify it; no silent omissions |
| 20 | Override audit | List every target-service override and its feature-specific reason; inherit when no reason exists |
| 21 | Maintenance/evolution plan | Broad or cross-cutting changes with ambiguous/current behavior must have a Frozen Maintenance / Evolution Plan before implementation; unresolved required decisions remain Blocked |
| 22 | Child collection contract | Full snapshot (D4-3): every row sent, saved rows with their id, missing rows removed |
| 23 | Money and VAT | Server totals; VAT per tax rate on the document, rounded once (D4-4) |
| 24 | Authorization contract | Actual route/action, backend operation and stable permission key or policy, prerequisites, assignability, record/branch scope and source evidence (UI26) |
| 25 | Business correctness | Every recommended rule states its business reasoning (block 1) |
| 26 | Approval presentation and policy ownership | For a model with a real approval contract, freeze its steps, state/history source, eligible actions, tab and status-modal surfaces, and the actual per-model Settings policy boundary (UI blocks 7 and 13). Do not infer approval for a model that lacks it |
| 27 | Document action log adoption | For a model exposing Log, record tracked/untracked write coverage, semantic action/reason ownership, tenant-checked root and related-child identities, view endpoint, shared read-only viewer, and historical-detail limits (BE18; UI7). The log does not authorize transitions or replace decision history |
| 28 | Screen dependencies and workflow | Run the applicability check below for each reviewed screen and reconcile the recorded paths at handoff |

### Screen dependencies and workflow (D4-28)

Apply this check in discovery for every screen review, including read-only reviews.
For tier S include only the affected dependency or action in the short result.
Use the [settings references](../references/settings/README.md) to find candidates.
Trace both directions from the actual route and operation:

1. **Inputs the screen consumes.** Find applicable Common settings, specialized
   configuration, numbering, policies and shared defaults. For each applicable
   setting, record its property, scope/key, source and actual reader, then the
   resulting UI or server behavior. Record defaults, absent/failed reads, draft
   and historical behavior, and read/invalidation timing where relevant (UI2).
2. **Configuration or data the screen supplies.** Trace directly affected
   consumers of a setting, master record, flag, status, lookup or action result
   that this screen creates or changes. Record the producer write, the consumer's
   real read/operation, the effect and any downstream guard. For Individual and
   Company, check each entity's own Fields, Forms & Fields and numbering paths,
   plus affected customer selection or linked-document flows. Keep the entities'
   settings and permissions distinct unless their shared owner is proven.
3. **Approval and downstream eligibility.** Check the registered document type,
   policy and actual transition/eligibility path, including approval of an upstream
   record when it gates a downstream action. Where applicable, trace policy
   steps/assignees, persisted status/history, authorized transitions and their
   operational or financial effects using the Action-state contract. Record the
   difference between configured policy, screens wired to it and confirmed adoption
   gaps. Use existing model behavior and accepted contracts for each path.
   Apply the three-layer workflow and state-machine classification in the
   Action-state contract below when the feature participates in a document
   chain, operational lifecycle, or approval policy.
4. **Access.** Use the Authorization contract for actual route, action and
   endpoint access, including settings reads/writes, dependent lookups, policy
   management, approval decisions and consuming operations where applicable.
   Resolve supporting grants and tenant/branch/record scope against server
   enforcement. Record public or Not applicable outcomes with evidence.

Reuse the existing review/contract rows. For each path, include its effect,
source file and symbol/line, and current coverage or unresolved decision.
Distinguish verified use, partial coverage, saved configuration without a proven
reader, and missing or uncertain behavior. Record Not applicable with the source
basis where a category does not apply. Link direct downstream screens and their
open findings without automatically widening the requested review or edit scope.
Reconcile these same rows with final source and owner checks at handoff.

### Grid and ListVM contract

Write the lists beside each other:

| Grid column or action need | Frontend property | Backend ListVM property | Contract status |
|---|---|---|---|
| Identity/action target | `id` | `Id` | |
| | | | |

Name every field removed from an oversized ListVM. Do not include tenant, audit,
delete, approval, calculated-write, editor-only, dropdown-only, or compatibility
fields unless a displayed row or action genuinely consumes them.

### Filter contract

| UI control | Angular filter property | Serialized query key | Backend lookup key | Parser/type | Default behavior |
|---|---|---|---|---|---|
| | | | | | |

Key casing is contractual. Verify absence, false, zero, empty string, date, enum,
and multi-select behavior explicitly. For protected list endpoints, record the
server-allowed direct filter, grid and sort fields separately, with types and
aliases. Reconcile access scope and result membership across count, page,
aggregates and export (BE9).

### Detail and write contract

| UI control or view field | Form control type | Detail DTO | Add DTO | Update DTO | Server-owned? | Validation owner |
|---|---|---|---|---|---|---|
| | | | | | | |

The client must not send subscription, document number, audit, delete, approval,
or calculated total fields unless an explicit contract says the user owns them.
For a field with a conditional grant, record how the final write checks the
stored baseline and how it handles a concurrent change (BE8).

### Action-state contract

**Downstream consumption is a separate status axis.** For each
source document, freeze the exact eligible source lines, downstream link, live/deleted
rules and capacity unit before showing Open, Partially Used, Closed and a percentage.
If the document has no positive eligible quantity, show No Quantity with no
percentage rather than a misleading Open. The server derives status from current
linked rows; it does not accept a status or percentage from a write DTO. A
cross-UOM document must not divide summed heterogeneous quantities; use a
documented line-wise measure. Filters execute before count, page and export.
Approval, source consumption and billing are independent: a fully converted
Purchase Request is not thereby invoiced. Billing labels Not Billed, Partially
Billed and Billed require a separately frozen posted-invoice linkage and
denominator for the owning model; do not infer them from a source conversion or
rename an existing bill-status enum without that contract. Purchase Request is
the first quantity-based example (BE14, BE9; UI4/5).

**Rejected downstream documents.** Freeze the consuming
approval states as part of each source-use contract. For Purchase Request →
Purchase Order, non-deleted Pending and Approved orders consume source quantity;
Rejected orders remain linked for history but release quantity and their
allocated source discount. Apply this one condition to the picker, remaining
capacity, saved status/percentage, filters and conversion write recheck. The
owner's 2026-10-24 unified lifecycle supersedes direct Approved-to-Rejected:
first perform guarded UnApprove, then reject the Pending order with a reason.
Rejection does not delete the source or order. Other
document chains must decide their own effective states before copying this rule.

Complete both tables before Phase 4 implementation. Do not infer coverage from
method names or from one screenshot menu.

| Approved-reference action | Target status | Evidence or exclusion reason |
|---|---|---|
| | Supported / Not Applicable / Missing / Conflicting | |

Every public action in the approved reference must appear once. `Not Applicable`
requires a domain reason such as a missing down-payment or receipt aggregate;
"not in the screenshot" is insufficient when written requirements or current
source demonstrate the action.

| Action | Exact source state | Exact target state | ListVM status/flag | Backend interface/service | Controller verb/route/payload | Angular service | UI interaction | Dependency/concurrency rule | Failure and refresh |
|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | |

For split state fields, write the complete tuple on both sides, for example
`Internal=Approved, Customer=Pending`; never document or validate one axis while
leaving the other implicit. A Supported row is incomplete if any vertical-slice
cell is blank.

For an approval-enabled model, record the current server-owned step/status and
history contract once. The saved editor's Approval tab and the list's separate
Approval Status modal, when both are requested, must read the same contract and
apply the same server eligibility to Approve/UnApprove/Reject controls. The modal is a
status and decision surface, not a second approval policy. Record the exact
step completion criteria, transition route, refresh behavior and any missing
legacy provenance. Configurable approval rules belong to Settings **per
model**. Verify the policy's adoption by the actual document and transition.
A model without a persisted approval lifecycle does not acquire one merely to
match another screen's presentation.

Owner scope update (2026-10-21): target eventual approval coverage is **all ERP
documents**, including documents with no financial effect. Inventory each
document family and freeze its current operational effects before migration.
For a financial document, Save remains a draft and Approve owns the journal's
first posting; Void removes its effective ledger impact by marking the retained
source-owned journal voided, without a reversing journal, subject to period,
allocation and downstream-use guards. For a nonfinancial document, Approve is
a validated state transition. A separate Void is justified only when approval
created a real operational effect that must be canceled with an audit trail;
otherwise use the model's ordinary reject/cancel lifecycle, with no Void action.
Neither action invents a journal. Some documents may
need approval before stock, service, scheduling or downstream writes; determine
that boundary per model rather than assuming all effects are financial. Per-model Settings policy
adoption depends on the model's complete transition and effect contract. Existing
posting timing follows that contract. A broad rollout requires the PLAN-00 impact map
and phased, source-supported migration of each document family.

Owner vocabulary decision (2026-10-22): use Pending, Approved and Rejected
consistently when an ERP document adopts approval. Approve means an eligible
Pending document becomes Approved and releases its model-owned effect;
UnApprove means an eligible Approved document returns to Pending; Reject means
an eligible Pending document becomes Rejected. Owner clarification2026-10-24:
the unified adoption graph makes Rejected terminal and removes the former
Approved-to-Rejected correction shortcut; no reopening a rejected document.
Reject/UnApprove require a saved nonblank reason≤500, with previous/new status,
actor and time retained. This supersedes earlier PO correction examples, not
their historical artifacts. Freeze eligibility,
required reason, dependency/period guards, effect removal, saved history and
legacy provenance per document before exposing any button. A financial invoice
cannot be unapproved merely by changing its status while its journal or
settlement remains effective. An operational document cannot be unapproved by
status change alone while its stock or downstream effect remains effective.
Where undo is impossible, use the frozen Void/Cancel path instead. Approval
Status modal and tab share the server state and actions; the separate read-only
Log displays recorded writes. Settings policy ownership remains per model.
The shared labels do not silently rename legacy persisted enum values;
each model documents its mapping and historical-row behavior.

#### Three-layer workflow and state-machine model

Owner architectural standard (2026-12-02, verified on Lease): when creating a new
screen or reviewing an existing one, evaluate three distinct layers and apply only
the layers the feature genuinely needs (record `Not applicable` with reason for
simple reference masters or lookups rather than inventing states or approvals):

1. **Business process flow (code-driven document chain).** Document-to-document
   handoffs (for example `LeaseInquiry` -> `LeaseQuotation` ->
   `LeaseMasterAgreement` -> `LeaseAgreement` -> `LeaseInvoice`, plus optional
   `LeaseQuotation` -> `PurchaseOrder`) belong in code (domain guards, source-use
   contracts and direct UI creation actions), never in a user-editable generic
   process builder. Classify every upstream/downstream link explicitly as
   *Mandatory*, *Optional-but-guarded when linked*, or *Not applicable*.
2. **Domain state machine (in-code lifecycle guard, no dedicated state table).**
   Entities with multi-action operational lifecycles centralize legal transitions
   and action guards in a dedicated domain lifecycle helper (reference:
   `LeaseAgreementLifecycle`) or explicit full-tuple predicates on the service
   (`LeaseQuotationService`, `LeaseMasterAgreementService`) backed by persisted
   entity columns/enums and existing stage/action logs. Do not add a separate
   generic state-machine database table.
3. **Dynamic approval workflow (`DocumentApproval`).** Tenant-configurable
   multi-level human approvals always use Sigma's existing `DocumentApproval`
   engine, never a parallel approval table. Classify each registered document
   explicitly:
   - **Blocking approval gate** (`DocumentApprovalCatalog` +
     `DocumentApprovalEndpointRules` `NativeSources` +
     `DocumentApprovalActionFilter` / `SiGmaDbContext` write boundary): place on
     pre-execution commercial, contractual or financial commitment boundaries
     (for example `LeaseQuotation` internal approval and `LeaseMasterAgreement`
     approval). Avoid duplicating blocking gates on high-volume child execution
     records already governed by an approved master agreement unless a real domain
     boundary requires it.
   - **Independent / sidecar review tracking** (`DocumentApprovalCatalog` +
     `injectApprovalStatusAction`, outside `NativeSources`): appropriate for
     pre-sales leads (`LeaseInquiry`) or daily operational execution records
     (`LeaseAgreement`, `RentalAgreement`, `Booking`) where blocking every record
     would stall operations while optional approval visibility remains useful.
   - **`DocumentApprovalSourceReader` alignment check:** for every document
     registered in `DocumentApprovalCatalog`, verify both
     `AllowsWorkflowReversal` (allowing valid post-revision editable states such
     as `LeaseQuotation` `InternalApproval=Pending, CustomerApproval=Revised`,
     and blocking terminal operational states such as `IsClosed` or `IsVoided`)
     and `Status`, so `sourceStatus` resolves cleanly instead of displaying a
     blank placeholder in the approval workspace.

#### Recording the state machine and workflow in a screen review

In the existing feature review, show the business journey first, then use the
Action-state table above for each stateful screen. Name the initial state,
terminal states and independent axes. Identify each axis as stored or derived,
give its writer or calculation and name the reader that presents it. A report
can consume another document's state. A reference picker may have no lifecycle
of its own. Record that outcome with its source and stop the transition check
there. For a tier S review, follow only the affected transition or reader.

For each action, trace the trigger and actor, effective permission and record
scope, full before/after state, server guard, side effects and downstream
dependencies. Include the applicable reverse, cancel, retry and stale or
concurrent decision paths. State what happens to reservations, quantities,
posting, allocations and history where the document owns them. Compare the
writer with the list, saved editor, approval workspace and downstream reader
where those surfaces exist. Cite a file and symbol for both ends. Give a
success scenario and a denied or stale scenario with observable outcomes.

For configurable approvals, follow one policy from Settings through its
assignee/step, decision endpoint and persisted version to the native write and
its effect. Record behavior with the policy disabled and enabled. Identify
whether the last human step authorizes a separate domain action or performs
it. Classify any manual-only, tracking-only or unwired path from evidence.
When approval stamps values on the header or lines, trace those writes through
the persistence guard and the source-revision calculation. Verify that the
guard admits the required posting outputs and still detects changes to the
inputs the approver reviewed.
At handoff identify the transition or reader that disagrees, the consequence
and the acceptance scenario. Label source evidence and executed results.

For example, take a stock purchase order for ten units. On an approved order,
an approved receipt of four gives partial receipt progress. A draft bill for
those four units reserves them. Approving that bill changes invoice coverage.
The order's approval remains Approved throughout. Check the identities and
quantities on each source line and the resulting states on both screens.
The applicable feature contract supplies the rules for other document chains.

### Override-justification contract

| Inherited virtual method | Override in target? | Exact feature-specific reason | Inherited behavior if not overridden |
|---|---|---|---|
| | Yes / No | Validation, aggregate reconciliation, dependency-aware delete, projection, or confirmed transition need | |

An override whose body only calls `base`, delegates to another override, or
returns the same inherited behavior is prohibited. The scoped reconciliation
must search the target service and controller for `override` and remove every
row without a recorded reason. Do not copy redundant overrides from a reference.

The quotation/action failure-prevention register lives with the quotation action cycle (UI
block 7).

### Authorization contract (UI26)

| Route, surface or action | Method/route and backend owner | Permission/policy, assignability and prerequisites | Tenant, record and branch capability | UI presentation and post-confirmation recheck | Source evidence and open findings |
|---|---|---|---|---|---|
| | | | | | |

Cover direct navigation and each consumed action, lookup, export and document
read. Where access depends on a saved record, use its authoritative scope.
Record unavailable keys or unadopted paths as gaps. Link to the existing source
contract and keep the scope proportional to the affected paths.

### Route and integration contract

| Route or dialog | Mode source | Detail requirement | Exit behavior | Provider/interceptor path | Parent refresh |
|---|---|---|---|---|---|
| | | | | | |

### Contract status

Use these statuses consistently:

- Confirmed — supported by authoritative source.
- Derived — deterministic and owned; the derivation is named.
- Not Applicable — a reference behavior is understood but the target lacks its
  required domain state or dependency; the concrete evidence is recorded.
- Missing — required behavior has no contract.
- Conflicting — authoritative consumers disagree.
- Uncertain — evidence is insufficient; do not implement automatically.

### Artifact status and closure
Every artifact starts with the status table: `Status` is one of Draft, Frozen, Blocked,
Implemented — source-only, Closed, and `Owner verification pending` is yes or no. Free text
such as "implemented and source-reviewed" is not a status.

A Frozen contract is a hand-off, not a deliverable. An implementation closes with the tier-appropriate
review or reconciliation evidence (Master1), the block 7 report, the shared-extraction result
(block 5) and the learning-protocol rows. An artifact never cites a file that does not exist
yet; it names the file it will create as *pending*. Source: `reviews/COMPANIES_PARALLEL_IMPLEMENTATION_FEATURE_REVIEW.md` D3.

---

