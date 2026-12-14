# Sigma workflow rules — live companion (core)

Read with [AGENTS.md](../AGENTS.md).

| Open on demand | Trigger |
|---|---|
| [Guides and packets](workflow/guides-and-packets.md) | Shape selection, packet use or book maintenance |
| [Implementation](workflow/implementation-rules.md) | Authorized source edits |
| [Artifacts and report](workflow/artifacts-and-report.md) | Artifact writing or M/L report |
| [Delegation](workflow/delegation.md) | Before considering subagents |

## 1. Authority order

1. Explicit user instructions for this task within §4.
2. Frozen contracts for the feature.
3. Workspace entry and companion.
4. Master Guide and applicable canonical UI/backend blocks.
5. Applicable generated packet after the drift check.
6. Screen skill. Report any rule without a level 4 owner as a defect.
7. Approved project reference for this shape.
8. Screenshots for functional requirements and visible content only.
9. Labelled reviewer inference with evidence.

Actual source determines current behavior. Report drift and resolved conflicts.
Caches, tool memories, archives and historical records have no rule authority.

## 2. Task modes and commands

Answer questions directly. Apply explicit limits first. A no-deletion
request protects every file while allowing other authorized edits.

- Unqualified `بدون تعديل` / `دون تعديل` means chat only. No file or data
  changes, builds, index updates or regeneration. Report packet
  drift and use the books. This overrides automated maintenance.
- Review (`دون تعديل المصدر`) preserves source, configuration,
  instructions and data. Master1 scales records. `راجع وسجل النتائج` requests
  a written record. Master8 governs derivative packets.
- Plan-first (اعرض الخطة الأول), discussion or freeze grants no execution.

| Command | Action and stopping point |
|---|---|
| `Plan` · خطط · `Maintenance / Evolution Plan` | All applicable PLAN-00 sections, then stop ([handoff](workflow/artifacts-and-report.md#complete-plan-handoff)). |
| `Review` · راجع · audit | Present [Master1's plan](../../master/01-governance-and-review-principles.md#planning-a-review), review read-only and reconcile under Master7. Plan-first stops before review. |
| `Feature Review end-to-end` | Read-only phases 0–6 report. |
| `Existing-State Audit` / `Impact Analysis` | Read-only inventory / impact map. |
| `Shared discovery and contract freeze review` / `Backend review` / `Frontend review` / `Final reconciliation` | Named phase only. |
| `Contract-First Split Review` | Freeze shared domain/API contracts, then review both layers. |
| `Implement` · نفذ · fix · refactor | Execute authorized work under frozen contracts. |
| `Review and implement confirmed fixes` · راجع وأصلح · راجع ونفذ الإصلاحات المؤكدة | Review, then implement only confirmed in-scope fixes. |
| `Continue` · أكمل · كمل | Resume within prior scope, mode and stops. Crossing a batch stop needs an explicit request. |
| `Verify` · تحقق | Report-only phase 6 comparison. Scoped builds and experimental database reads allowed. |
| `Close` · اقفل | Phase 6 reconciliation and closure. |

Implement in one pass through discovery, consumed contract freeze, changes,
scoped diff, verification, reconciliation and the authorized screen guide.
`run review and refactor direct` and `run make all review and refactor` include
phases 0–1 and applicable later phases. Name blockers and pause only dependent
work for Missing, Conflicting or Uncertain business, API, financial, permission
or state decisions. Advance only after freeze or approved assumptions.

`approve reviewer assumptions` covers only enumerated conservative low-risk
implementation choices recorded with source evidence in the contract. It cannot
supply missing APIs, fields, permissions, invariants, transitions or destructive
action rules.

Apply [Master2's screenshot scope](../../master/02-screenshot-and-visual-evidence-policy.md#screenshot-backed-scope-from-the-user-request)
and its reserved owner decisions. Preserve approved designs. Videos and notes
inform workflows and business rules.

## 3. Proportional tier and opening

Choose [Master1's tier and reading route](../../master/01-governance-and-review-principles.md#proportional-process).
Give its scaled opening before application source discovery without an
approval pause. Name applicable shapes afterwards.

Find `reviews/**/<FEATURE>_*.md` by name. Read `<FEATURE>_CURRENT_STATE.md`
first if present, then active contracts and relevant sections. Above 20 KB
list headings first and read only needed ranges.

## 4. Permissions

| Allowed without asking (within the requested task) | Requires the user's explicit request | Never without separate explicit authorization |
|---|---|---|
| Scoped local builds of affected projects, including a changed test project (Master5) | Browser automation / application verification (limited to the requested screen and workflow) | Production or out-of-project databases |
| Scoped tests for changed code and lint of changed files during authorized implementation (Master5) | Full test suites, end-to-end runs | Full data reset, database drop |
| Reads, writes, scoped repairs and experimental-duplicate deletion in verified Sigma local/hosted development/test databases (Master1) | Commits, pushes, deployments | Mutating other external systems |
| Creating and applying the scoped EF migration an authorized implementation needs, on the verified experimental database (Master1/7) | Graphify (current task only; state `graphify-out/` build date) | Editing generated packets directly |
| Regenerating packets through the generator after canonical changes (documentation maintenance) | Migrations outside an authorized implementation's scope | Reading retired `SIGMA_FRONTEND_REVIEW_GUIDE.md` / `SIGMA_BACKEND_REVIEW_GUIDE.md` (any copy) |

Also prohibited: the Sigma MCP server, full-solution scanning, unrelated
refactoring, uncontrolled or overlapping subagents, delegation before shared
contracts are frozen, and modifying approved reference modules outside explicit
scope. Skills and documents grant no extra permission. Verify the actual
database target and bounded scope before any database write and record what ran.

Apply Master1's clean-start rule.

## 5. Evidence gates for screen/API work

Use [the screen skill](skills/sigma-screen-refactor/SKILL.md) §2 and its
named owners. Limit tier S to the affected element.

## 6. Scope

Stay within the requested feature and layers, including their direct dependencies.
Preserve architecture, API conventions, permissions, invariants, RTL, responsive
layouts and themes unless changed by instruction or contract.
Update all in-scope producers and consumers together. Preserve unrelated changes.

## 7. Minimum handoff (every implementation)

Review each affected repository's scoped diff, including documentation.
Separate source findings, build targets, tests and lint (commands, counts,
outcomes) and pending runtime, browser, visual or SQL checks. Never claim
unrun checks. Suggest a commit per repository without committing.

Tier S names files, decision, owner block, verification and owner check.
M/L use [report guide](workflow/artifacts-and-report.md#final-report).

## 8. Communication

Reply proportionally in Arabic. Start paragraphs and list items in Arabic.
Separate paths, identifiers and code. Use Arabic actions, full questions
and clear short options. Agent files use English (Master8). Preserve old
Arabic records and bilingual in-app guides.

## 9. Maintaining these instructions

Update the owning block and affected entry summary. For reusable lessons
add only a skill pointer and record the change in `CHANGELOG.md`. Report
pending promotion if blocked. Keep feature decisions in feature contracts.

Apply [Master8](../../master/08-packet-generation-and-governance.md#packet-rules)
and run [both checks](../../recipe-system/README.md#read-only-companion-checks)
after book, template or manifest changes.
