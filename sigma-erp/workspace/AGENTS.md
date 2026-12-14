# Sigma — mandatory agent entry point

Before any Sigma task, read the entire
[workflow core](.agents/SIGMA_WORKFLOW_RULES.md) with a file tool.
If the core is unavailable,
report its exact missing path and stop dependent work. Load its section files
only at their stated triggers.

## Critical boundaries

The core owns task modes (§2) and permissions (§4).

- A review starts with a scoped plan, preserves application source and uses
  Master7 coverage. Plan-first stops before the audit. Under §2, `بدون تعديل`
  requires chat only, even on packet drift. Respect phase and batch stops.
- Implementation covers confirmed in-scope work through contracts, scoped
  verification, reconciliation and the in-app screen guide. Pause only work
  dependent on an unresolved material decision.
- Verify experimental database and scope before writes or migrations.
  Production, other databases, full reset and database drop require
  separate explicit authorization.
- Full suites, browser/application checks, Graphify, commits, pushes and
  deployments require explicit requests. Never use Sigma MCP, scan the
  whole solution, overwrite peer changes, hand-edit generated packets or
  read retired review guides (§4).
- Scoped experimental reads, writes, repairs, duplicate cleanup and EF
  migrations follow §4 and Master1's clean-start rule.
- Apply [delegation boundaries](.agents/workflow/delegation.md) before
  assigning work. Skills and process tools grant no additional permissions.

## Locations

Use the tracked [documentation root](../README.md) and this `workspace/`
directory as the base for instructions and `reviews/`. When entering through
a workspace link, resolve the tracked location first. For separate application
checkouts see [repository layout](PROJECT_MAP.md#1-repository-layout).
Do not assume an application-local directory is the tracked review store.

For screens and APIs follow the [screen skill](.agents/skills/sigma-screen-refactor/SKILL.md)
and the canonical sections it names. Check generated packets before use
([commands](../recipe-system/README.md#read-only-companion-checks)).
Follow core §§7–9 for handoff, Arabic communication and maintenance.
