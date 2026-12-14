# Sigma Feature Review Artifacts: {{Feature}}

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |

Use applicable sections in the active review under Master1. Follow companion
§2 before writing. For chat-only work present evidence inline. Tier S uses
the short handoff. Do not copy empty sections or duplicate a frozen contract.

## Review metadata

| Item | Value |
|---|---|
| Feature | {{Feature}} |
| Requested outcome | |
| Review date | |
| Reviewer | |
| Master version | |
| UI book version | |
| Backend book version | |
| Packet check result | |
| Maintenance / Evolution Plan | Not required / Frozen / Blocked + artifact path |

## Review plan

Apply Master1's two inventories. Start with the first three columns. Note
unknown applicability with its question and source. Keep stable IDs, include
each affected screen, and fill the remaining columns as work progresses.
Link detailed evidence such as Master4 decisions, Master6 finding details and
the responsive matrix by ID. Preserve any frozen input and cite its row ID.

| ID and screen, mode or handoff | Check, owner and acceptance criterion | Planned source or exclusion reason | Evidence and outcome | Action or decision | Verification or blocker and effect |
|---|---|---|---|---|---|
| | | | | | |

## Feature Review Manifest

| Item | Decision or evidence |
|---|---|
| Frontend scope | |
| Backend scope | |
| Direct shared dependencies | |
| Existing user changes | |
| Evidence IDs | |
| Analysis-guide review (Master2/4) | Relevant chapter and original screen-explanation IDs/links actually read, Sigma comparison, accepted/excluded items and gaps, or supported Not applicable |
| Sidebar/code cycle comparison (Master2/4) | Dated section/state/controller/service sources and file:line/hash, relevant document links/actions, evidence kind, actual Sigma owner/contract comparison and accepted/excluded/unresolved disposition; use Master4's rows |
| UI shapes | |
| Backend pattern | |
| Approved references | |
| Routes and modes | |
| Endpoints | |
| Actions | |
| Permission mechanism | Link the actual session/route policy and backend authorization contract (UI26, Master4) |
| Screen dependencies and workflow (D4-28) | Link the applicable evidence rows or supported Not applicable outcomes |
| State machine and workflow | Link the journey, transitions and reader outcomes under Master4 “Recording the state machine and workflow in a screen review”, or give the source-backed applicability decision. |
| Overrides and forwarding methods (Master5 topic `05/03`) | Member, base member, caller and Keep/Simplify/Remove decision, or no in-scope candidates |
| Screen data readiness (Master5) | Link the data readiness rows for each in-scope screen |
| Applicable phases | |
| Skipped phases and reason | |
| Explicit exclusions | |

## Screen data readiness (Master5)

| Screen and demo scenario | Data scope, display names and relationship checks | Evidence and diagnosis | Planned action, owner and authorization | Before/after evidence and pending checks |
|---|---|---|---|---|
| | | Legacy data / Current write gap / Unverified / No finding | | |

## Screen user guide completion (Master7)

Complete for authorized frontend/full-stack screen implementation; for other
scopes record the applicable follow-up without expanding source-edit authority.
Create/update the guide after reconciling the screen and before final handoff.

| Screen/topic identity | Content file | Module guide route / sidebar entry | Final source supporting purpose, steps, actions and constraints | EN/AR coverage | Source status / owner verification pending |
|---|---|---|---|---|---|
| | | | | | |

## Evidence Register

| Evidence ID | File/source | Screen and state | Locale/direction | Viewport | Role | Date/version | Current or historical | Notes |
|---|---|---|---|---|---|---|---|---|
| | | | | | | | | |

## Functional Evidence Tables

Create one group per screenshot or workflow source.

| Evidence | Classification | Required feature behavior | Owning phase | Guide-compliant implementation |
|---|---|---|---|---|
| | | | | |

## Grid Column Contract

| Evidence ID | Visible label | Proposed field | Frontend property | Backend ListVM property | Display transformation | Filterable | Sortable | Exported | Contract status | Confidence |
|---|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | | |

Fields removed from the ListVM:

| Field | Previous source | Reason removed | Direct consumers checked |
|---|---|---|---|
| | | | |

## Filter Contract

| UI control | Angular property | Serialized query key | Backend lookup key | Parser/type | Default/absence behavior | Contract status |
|---|---|---|---|---|---|---|
| | | | | | | |

For protected lists, record the exact server-approved direct filter, grid and
sort fields, their types and aliases. Reconcile the scoped count, aggregates,
paging and export under the minimum grants (BE9).

## Paging and Refresh Contract

| Event | Requested page | Retain filters | Retain sort | Empty-last-page behavior | Refresh target |
|---|---|---|---|---|---|
| Initial load | | | | | |
| Search | | | | | |
| Page change | | | | | |
| Delete success | | | | | |
| Editor success | | | | | |
| Custom action success | | | | | |

## Detail and Write Contract

| UI field | Form control type | Detail DTO | Add DTO | Update DTO | Server-owned | Validation owner | Contract status |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

## Mode and Dirty-Exit Contract

| Mode or exit | Source | Loads detail | Editable | Primary action | Pristine behavior | Dirty behavior | Busy behavior |
|---|---|---|---|---|---|---|---|
| Create | | | | | | | |
| Edit | | | | | | | |
| View | | | | | | | |
| Cancel | | | | | | | |
| Close control | | | | | | | |
| Escape | | | | | | | |
| Route/back | | | | | | | |

## Child and Upload Contract

| Item | Client draft state | Backend/API owner | Validation | Transaction/reconciliation | Cleanup | Failure recovery | Contract status |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

## Action-State Contract

| Action | Owner surface | Visible when | Disabled when | Server permits when | Confirmation/input | Busy guard | Success state | Refresh | Failure recovery |
|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | |

## Authorization Contract (UI26, Master4)

| Route, surface or action | Method/route and server owner | Permission/policy, assignability and prerequisites | Tenant, record and branch capability | UI condition and post-confirmation recheck | Source evidence and open findings |
|---|---|---|---|---|---|
| | | | | | |

| Sent write scenario | Settlement/draft owner | Result visibility | Refresh owner and still-allowed read scope | Evidence or pending check |
|---|---|---|---|---|
| Same session loses write while read remains | | | | |
| Actor/session changes during the request | | | | |

## Applicable Authorization Scenarios (Master5/7)

Reuse a row already holding this evidence instead of duplicating it. Select
only scenarios relevant to the approved contract and changed paths.

| Scenario and actor/branch capability | Entry path and producer/consumer symbols | Expected values, state and exit | Source evidence or open finding | Executed check or pending acceptance |
|---|---|---|---|---|
| Generated document into its next affected action | | | | |
| View or operation withdrawn then restored on a dirty draft | | | | |
| Sent write resolves during denial or after restoration | | | | |
| Generated-document read grant or print expires | | | | |

## Route, Provider, and Event Contract

| Route/dialog/service | Mode/source | Provider/injector | Interceptor path | Event/result | Consumer | Refresh/exit | Risk |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

## Success Feedback Contract

| Mutation/workflow | Success owner | Interceptor suppressed | Final success point | Duplicate-notification risk | Evidence/status |
|---|---|---|---|---|---|
| | Global interceptor / Feature composite / Silent by contract | Yes / No | | | |

## Unresolved Requirements Register

| Requirement | Evidence | Status | Missing source or decision | Blocked phase | Safe work that may continue | Owner |
|---|---|---|---|---|---|---|
| | | | | | | |

## Findings and Handoffs

Add Master6 details only for material findings. Reference the review row for
its evidence, status and action. Include business reasoning for recommendations.

| Check ID | Impact and severity | Confidence | Owning phase and consumers | Business reasoning |
|---|---|---|---|---|
| | | | | |

## Final Reconciliation

Complete the [review rows](#review-plan) under Master7, including any missed
checks. For each affected contract pair producer and consumer evidence with
the final source, outcome and action in that row. Refer to an existing
specialized contract table where it holds the comparison.

## Verification and Handoff

Use the verification column for applicable checks. Add a row for a shared
check once, naming all surfaces it covers. Check the following where relevant.

- Review scoped diffs, imports, types, merge markers and whitespace.
- Trace routes, providers, interceptor authorization for protected reads and
  mutations, single success feedback and both failure channels.
- Compare frontend/backend contracts, mapping and server-owned fields.
  Check least privilege, saved record, branch and filter/sort scope on
  custom and inherited endpoints.
- Check search after edit-only lookup failure, expired filter overlays and
  cancel returning false from exit guards. Verify both languages.
- Check test signatures, visibility, project inclusion and isolated fixtures.
  Record build targets including changed test projects, affected tests and
  changed-file lint with commands, counts and results.
- Link operation mapping, findings, schema readiness, migration ID, target,
  history, schema and row checks. Distinguish runtime and owner acceptance
  from source evidence. Name pending actions and their effect.
