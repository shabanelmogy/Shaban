# Sigma Feature Review Master Guide — Canonical

| | |
|---|---|
| Status | **Canonical.** Binding for Sigma feature review and implementation orchestration |
| Version | 1.33 |
| Last verified against documentation system | 2026-10-01 (completion plan R5–R8; history in `CHANGELOG.md`) |
| Verification | Documentation structure and source inspection only |
| Last content change | 2026-12-14 — scope, review evidence and authority routing. Historical verification dates remain unchanged. |

This guide defines how a Sigma feature is scoped, reviewed, implemented, and
reconciled across Angular and .NET. It owns global review rules and contract
invariants. It does not duplicate platform implementation recipes.

Use these books alongside the Master Guide for implementation.

- `SIGMA_UI_PATTERNS.md` — Angular implementation patterns.
- `SIGMA_BACKEND_PATTERNS.md` — .NET, persistence, and API patterns.

When this guide states a global invariant and a pattern book supplies the
implementation, both apply. Generated phase and task packets are derivative
artifacts selected from these authorities.

## Authority order

Follow the [workspace authority order](../workspace/.agents/SIGMA_WORKFLOW_RULES.md#1-authority-order)
for all decisions, including frozen contracts. Report differences from actual
source. If a packet conflicts with the books, use the canonical block and
follow [Master8](08-packet-generation-and-governance.md#packet-rules) within
the task's write boundary.

## Document roles

| Document | Role | May define new authority? |
|---|---|---|
| This Master Guide | Global review process and contract invariants | Yes |
| UI and backend pattern books | Platform implementation patterns | Yes |
| Generated phase packets | Bounded review procedures and required outputs | No |
| `sigma-screen-refactor` skill | Operational checklist digest of the books for screen work; new lessons are written to the owning book block in the same task | No |
| Generated task recipes | Linear implementation procedures for a task shape | No |
| Approved project references | Concrete examples of an approved pattern | No |
| Screenshots and videos | Functional evidence | No |
| Review artifacts | Feature-specific decisions and traceability | No |

## Contents

1. [Governance and review principles](01-governance-and-review-principles.md)
2. [Screenshot and visual evidence policy](02-screenshot-and-visual-evidence-policy.md)
3. [Phase model, ownership, and dependencies](03-phase-model-ownership-and-dependencies.md)
4. [Required decisions, artifacts, and contract invariants](04-required-decisions-artifacts-and-contract-invariants.md)
5. [Continuous quality gates](05-continuous-quality-gates.md), including [Production notes](05/04-production-notes.md#production-notes)
6. [Human and AI review protocol](06-human-and-ai-review-protocol.md)
7. [End-to-end reconciliation and final report](07-end-to-end-reconciliation-and-final-report.md)
8. [Packet generation and governance](08-packet-generation-and-governance.md)

---
