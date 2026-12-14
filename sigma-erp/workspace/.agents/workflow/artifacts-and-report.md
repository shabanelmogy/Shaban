# Sigma workflow — artifacts and final report

On-demand section of the live companion (`../SIGMA_WORKFLOW_RULES.md`). Read when
writing a review/contract/plan artifact or a tier M/L final report. Tier S uses
the short report in companion section 7.

## Required decisions and artifacts

Apply [core §2](../SIGMA_WORKFLOW_RULES.md#2-task-modes-and-commands) before
writing. [Master1](../../../master/01-governance-and-review-principles.md#proportional-process)
selects the record by tier. Use the applicable [Master4 contracts](../../../master/04-required-decisions-artifacts-and-contract-invariants.md)
and the [review table](../../../recipe-system/templates/FEATURE-REVIEW-ARTIFACTS.template.md#review-plan).
Keep one active set of rows. A separate plan, freeze, impact analysis or
reconciliation is justified by an explicit request, a required planning trigger
or an independent handoff. Never overwrite a frozen decision.

Identify the exact source or owner needed for each Missing, Conflicting or
Uncertain decision. Apply core §2 before using reviewer assumptions.

## Output artifacts

Use the tracked [reviews directory](../../reviews/) for all paths below.
For a linked application workspace verify it points to this directory before
writing. Preserve separate local records.

| Artifact | File name |
|---|---|
| Feature review | `<FEATURE_NAME>_FEATURE_REVIEW.md` |
| Full-stack review | `<FEATURE_NAME>_FULL_STACK_REVIEW.md` |
| Contract freeze | `<FEATURE_NAME>_<SCOPE>_CONTRACT_FREEZE.md` |
| Maintenance / Evolution Plan | `<FEATURE_NAME>_MAINTENANCE_EVOLUTION_PLAN.md` |
| Impact Analysis | `<FEATURE_NAME>_IMPACT_ANALYSIS.md` |
| Final reconciliation | `<FEATURE_NAME>_FINAL_RECONCILIATION.md` |
| Current state (read first) | `<FEATURE_NAME>_CURRENT_STATE.md` — at most 4 KB; when to write and rewrite it: Master8 §Section-level reading and current-state files |
| Documentation-system audit | `SIGMA_DOCUMENTATION_SYSTEM_AUDIT.md` |
| Multi-part feature | `<FeatureFolder>/<FILE>.md` |

- Use uppercase snake case for the feature name and place the scope qualifier
  after it. One contract-freeze file records one frozen handoff; do not append
  an unrelated handoff to it.
- When a reconciliation belongs to a feature review rather than to a separate
  handoff, record it as a section of that review artifact instead of a separate
  file.
- A frozen artifact is a historical record of the decision and its evidence. If
  a later instruction changes the contract, record the change and the reason
  rather than silently rewriting the earlier decision.
- Review instruction and artifact diffs in the Shaban documentation
  repository under `sigma-erp/workspace/` (companion §7).
- Create only the artifacts the requested scope requires.
- Every new artifact starts with a status table containing at least
  `Status` — one of `Draft`, `Frozen`, `Blocked`, `Implemented — source-only`,
  or `Closed` — and `Owner verification pending` — `yes` or `no`. Free-text
  statuses such as "Completed" are not used. Preserve historical and frozen
  evidence. Update an active review in place without rewriting prior decisions.

## Complete-plan handoff

For `Plan` or `Maintenance / Evolution Plan` expose all applicable PLAN-00
sections in chat and in the plan when writing is allowed. This includes
current state, scope and exclusions, reference evidence, screen and data
readiness, correction or retention rules, impact map, ambiguity register,
Keep/Extend/Refactor/Replace/Create/Remove decisions, target contracts,
migration/backfill/compatibility, dependency-ordered implementation slices,
verification and rollback, and open decisions. Mark an inapplicable section
with its reason instead of dropping it from the plan.

## Final report

Use [Master7 coverage](../../../master/07-end-to-end-reconciliation-and-final-report.md#coverage-of-a-screen-review)
and core §7. Keep applicable detail in the active record and link evidence
once. In chat-only mode include the needed evidence inline. Never link a
nonexistent file.

| Request | Lead with | Include |
|---|---|---|
| Small change | Outcome | Affected files, rule, verification and pending owner check |
| Review | Findings in severity order, or no findings in the checked scope | Impact, evidence, recommendation, limits and unresolved risks |
| Screen implementation | Delivered behavior and material decisions | Contract changes, guide and verification, pending runtime acceptance |
| Module or cycle | Overall status and status per stage | Cross-screen effects, high risks, reconciliation and open decisions |

For applicable checks keep producer and consumer evidence together, including
grid columns against ListVM, mapping, business calculations, permissions,
shared extraction or remaining copies, operation and query performance,
index costs, and migration target and results. Distinguish measured timing
from estimates. Identify delegated work and integration when used.
Do not reproduce the full checklist in chat or add unrelated headings.
