## 8. Packet generation and governance

Generated packets live under `recipe-system/generated/`. Their templates and
source dependencies live in `recipe-system/templates/` and
`recipe-manifest.json`.

### Packet rules

- Apply [the command write boundary](../workspace/.agents/SIGMA_WORKFLOW_RULES.md#2-task-modes-and-commands)
  before any maintenance below, including packet refresh, logging and
  current-state updates. Under no-write instructions report stale packets,
  continue from canonical sources and leave files untouched.

- Generated packets are never edited directly.
- Each packet declares exact canonical source-block dependencies.
- Each packet carries source fingerprints.
- Run `Generate-SigmaRecipes.ps1 -Check` before using a packet.
- Read-only companions in `recipe-system/`: `Check-Translations.ps1` (en/ar key parity, UI
  block 23) and `Check-BookReferences.ps1` (documentation links and block references by
  default; application paths/types/styles only inside explicitly supplied feature scopes).
  A documentation check must not trigger a full application-source scan.
- Keep packets current throughout each task. After changing a canonical block, template or manifest dependency/
  reference, regenerate the affected packets in the same task, semantically
  review them and rerun `-Check` before use or handoff. Do not defer routine
  regeneration to the owner.
- When the initial check reports existing drift, reconcile stale template and
  manifest claims against canonical evidence, then regenerate and semantically
  review the affected packets before using them. Standing authorization covers
  derivative documentation maintenance during source-read-only reviews as well;
  it does not authorize application-source edits or new canonical decisions.
- Preserve unrelated changes and record refreshed packet IDs, check results and
  semantic-review evidence in the task review. When a required source is missing
  or a semantic conflict cannot be resolved from canonical evidence, do not use
  the affected packet; use canonical sources and report the precise blocker.
- Regeneration is followed by semantic review; a matching hash proves
  synchronization, not correctness.
- Manifest `approvedReferences` are reconciled against the canonical per-shape
  reference tables during semantic review. A green fingerprint check does not
  prove that a separately stored reference still has the correct role.
- Templates own phase-specific steps and outputs. The generator supplies
  the common [packet guidance](../recipe-system/README.md#adding-a-packet-or-recipe).
  Follow the owning book sections for rules and approved reference roles.

### Packet families

- `PLAN-*` packets guide pre-implementation maintenance/evolution planning when
  current behavior must be understood and target contracts decided before phases.
- `PHASE-*` packets guide bounded review phases.
- `RECIPE-*` packets guide implementation for a known task shape.

A feature may require several phase packets and one implementation recipe. Phase
packets establish and reconcile contracts; task recipes implement an approved
shape.

### Current-state entry and execution skill
The [README](../README.md) routes users to the current books and references.
Apply Master1's proportional tiers before selecting artifacts.

**Loadable instruction entry.** Keep the critical boundaries and mandatory
read link near the start of [AGENTS.md](../workspace/AGENTS.md). The
[live core](../workspace/.agents/SIGMA_WORKFLOW_RULES.md) owns workflow and
permissions. Keep the entry within the host's combined instruction budget.
Preserve all rules when splitting instructions.

**Core and on-demand sections.** Each rule has one owner. Other files link
to it. Packet templates, screen files and companion sections are checklists
that cite the owning block or topic. Artifact tables describe document
structure. The [screen catalog](../ui/screens/00-catalog.md) owns topic
routing. Keep only gate checks and routing pointers in the screen skill.
Follow the core's §9 learning protocol and preserve traceable evidence
when compacting a router.

**Retention.** Keep active plans, frozen decisions and unresolved items
discoverable. Archive superseded skills, completed records and old changelog
entries by lifecycle, updating callers after moves. The [review index](../workspace/reviews/INDEX.md)
routes the most recent 30 recorded items through one primary link each.
Prefer a module summary if it points to the relevant evidence. Keep displaced
records at their existing paths. Being outside the table says nothing about
acceptance. Earlier navigation is in [the archive](../workspace/reviews/Archive/README.md).

**Section-level reading and current-state files.** Agents read a
large block, packet or review by section: list its headings, then read only the
needed line ranges. The skill routes to named sections (`UI20 §Filter bar`)
where a block holds several topics. For a review above 40 KB, create
`<FEATURE>_CURRENT_STATE.md` beside it at the next recorded round. Keep it
within 4 KB with status, latest round, contracts, pending items and useful
headings. Refresh it in each later recorded round. A chat-only result under
Master1 never triggers file maintenance. The full review stays at its path so
existing links and anchors keep working. Without a summary, list the review's
headings and read only the needed section.

**Block topic folders.** A block that covers several independent
topics keeps its number and main file (`ui/13-modal-with-tabs.md`) and moves each
topic into `<book>/<NN>/<nn>-<topic>.md`. The main file lists its topic files near
the top; a topic file is part of the same block, with the same status and
authority, so references such as "UI13" stay valid. `Generate-SigmaRecipes.ps1`
fingerprints the main file followed by its topic files, so a topic change makes
dependent packets stale. Agents read the main file's list and then only the
needed topic file. Blocks with topic folders: Master5, UI1, UI2, UI4, UI6, UI7, UI13, UI14,
UI16, UI17, UI18, UI19, UI20, UI22, UI24, BE14, BE15 and BE18.

**Language of agent-facing files.** Files written
for agents — instructions, canonical blocks, packets, review/contract/plan
artifacts, `*_CURRENT_STATE.md` and `reviews/INDEX.md` — are written in English.
Replies to the owner follow the companion's Arabic communication rule, and the
in-app user guide remains bilingual application content. Existing Arabic
artifacts are not translated retroactively; a feature's next round writes its
current-state file in English.

**Rule text without history.** A canonical block states the current
rule. When a correction or owner clarification changes a rule, rewrite the rule
in place and record the date, source and superseded wording in `CHANGELOG.md`;
do not append a dated note beside the old text. Bold rule labels carry no date;
a heading date is kept only where links depend on the anchor.

[Reference checks](../recipe-system/README.md#read-only-companion-checks)
require the workspace entry, live core, four workflow sections, screen skill,
review index, Gemini entry and project map. The reference checker enforces these size budgets and fails when one is
exceeded: `AGENTS.md` 8 KB, the companion core 14 KB, each companion section
file 12 KB, the skill 15 KB, `reviews/INDEX.md` 12 KB, each
`*_CURRENT_STATE.md` 4 KB, and fails a current-state file without an allowed
`Status` and `Owner verification pending` row. It warns (without failing) for a canonical block over
30 KB. It also
reports paragraphs repeated verbatim across the instruction files. Raise a budget only
by an explicit owner decision recorded here, never to absorb restated rules.

Use current books for implementation. Never execute from archived skill
snapshots. Promote any missing owner before removing a sole live instruction.
Process skills may assist within the companion's authority and permissions.

State the current approved target separately from source that has not migrated
to it. A source verification date names the checked scope; a targeted check does
not certify every example or an application's runtime. Archive content has no
independent authority and is read only for a named historical decision.

### Applying a documentation change

1. Change the applicable canonical source.
2. Update dependencies or templates when semantics change.
3. Regenerate affected packets.
4. Run check mode.
5. Pilot material boundary changes on a simple list/modal feature, a routed
   aggregate editor, and a state-transition feature.
6. Compare missed, duplicate, and cross-phase findings.
7. Promote the change only after the master, canonical books, templates,
   generated packets, and workspace instructions agree.
