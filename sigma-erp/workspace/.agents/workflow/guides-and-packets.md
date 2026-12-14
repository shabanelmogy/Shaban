# Sigma workflow — guides and packets

On-demand section of the live companion (`../SIGMA_WORKFLOW_RULES.md`). Read when
using generated packets, selecting shapes, or maintaining books/packets. The
core authority order (companion section 1) governs.

## Shapes and references

Name the selected backend and UI shapes after source discovery. Do not treat a
similar recently implemented feature as canonical merely because its behavior
looks close; select the pattern from the guides first, then use only the
approved reference named for that shape. Record canonical exceptions such as
operational logs, reports, settings, and stateful aggregates explicitly instead
of forcing every feature through generic CRUD.

## Drift check and continuous packet maintenance

[Master8](../../../master/08-packet-generation-and-governance.md#packet-rules)
owns packet generation, drift recovery, semantic review and evidence. Run
[the read-only check](../../../recipe-system/README.md#read-only-companion-checks)
before using a [generated packet](../../../recipe-system/generated/).
Prefer the [checked reading command](../../../recipe-system/README.md#check-synchronization)
with `-Check -Recipe <id> -ShowInstructions` for one packet. It verifies all
packets first. Use the full files for fingerprint audits. Follow Master8 on drift.
Use the [command reference](../../../SIGMA_COMMAND_REFERENCE_AR.md) for examples only.

Apply [Master1](../../../master/01-governance-and-review-principles.md#proportional-process)
before the table. For an isolated element use only the affected rule and
checks. Select a phase packet for a named phase or an applicable workstream.

| Work shape | Required entry point |
|---|---|
| Explicit planning or a change meeting Master1 planning criteria | `PLAN-00-maintenance-evolution.md` before any phase packet |
| Screenshot or requirement extraction | `PHASE-00-discovery-evidence.md` |
| Backend, persistence, DTO, or API boundary | `PHASE-01-domain-api.md` |
| Grid, filters, paging, ListVM, or export | `PHASE-02-read-grid.md` |
| Create/Edit/View, form, child, document, or upload | `PHASE-03-detail-write.md` |
| Delete, activate, approve, post, void, finalize, or another domain transition | `PHASE-04-domain-actions.md` after its backend and owning-UI contracts |
| Route, provider, interceptor, event, or runtime wiring | `PHASE-05-integration-runtime.md` |
| Broad feature completion | `PHASE-06-final-reconciliation.md` after every applicable prior phase |
| Implementing an approved Angular list shape | `PHASE-02-read-grid.md` after the read contract is frozen, using UI pattern blocks 5–7 |
| Shape without a task recipe | Applicable phase packet plus the smallest canonical block dependency closure it names |

Phases 2 and 3 may be reviewed in parallel only after Phase 1 freezes the
contracts they consume. Phase 4 is conditional and does not own ordinary Save,
Search, paging, or Export. Cross-cutting standards apply in every phase and are
audited again in Phase 6. `PLAN-00` owns planning only and no implementation
phase; its output is the plan the applicable phases then execute.

Follow the [Master](../../../SIGMA_FEATURE_REVIEW_MASTER.md),
[UI](../../../SIGMA_UI_PATTERNS.md) and [backend](../../../SIGMA_BACKEND_PATTERNS.md)
indexes from the documentation root.

Each guide is stored as one file per block (`master/`, `ui/`, `backend/` next to
the index file of the same name); "UI block 17" is `ui/17-*.md`, plus its topic
folder `ui/17/` when the block has one (Master8). For screen
work, pick the screen type first in `ui/screens/00-catalog.md`; each screen file
lists the blocks to read and adds no rule of its own.

Each canonical document states a version and verification date. If a snippet
disagrees with current source, current source wins for factual behavior and the
documentation drift must be reported.

The retired names in companion §4 are prohibited in every folder and copy.
A scoped search may identify their paths. Never read, cite or follow them.
Record sightings in the documentation audit only.

Use only patterns labelled **Canonical** for new work. Follow a **Transitional** pattern only where the guide explicitly requires compatibility with the current architecture, and never copy a pattern labelled **Legacy — do not copy**.

Each book ends with a prioritised backlog of known defects. Check it before reporting an existing problem as new, and do not "fix" a listed item outside the requested scope.

Reference modules may be inspected but must not be modified unless the user explicitly places them in scope.
