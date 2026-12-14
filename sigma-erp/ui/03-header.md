## 3. Header

> **Status: Canonical**

Always `app-feature-title` with the Create button in its slot. Never a second
title in the authenticated shell toolbar.

The subtitle is optional. Under Master5's task-content-space gate, omit a
subtitle that merely repeats the title or explains a routine workflow already
covered by the in-app guide. Preserve the shared title geometry, actions and
required record-identifying editor subtitle (block13); do not compensate with
feature-specific header spacing.

`app-feature-title` owns the default title inset: 8px from the panel's top, left,
and right edges with an 8px bottom margin, matching the component host margin.
Owner spacing correction (2026-10-12): reduce the shared default bottom margin
from16px to8px so the title and following filters sit closer. Preserve the
parent shell's gap, title geometry and report-shell overrides from block20.
The shared report/workspace alignment exceptions are defined below. A
feature must not compensate by re-padding the title or the panel; where the
title needs a compensating offset, match the responsive panel padding instead.

**Horizontal page tabs.** Routed panels with a horizontal `app-editor-tabs`
strip directly in the panel or its editor form use a 4px bottom margin on the
title. List and editor panels with these tabs use a 4px row gap. A strip that
is a direct child of one of those panels uses the panel gap alone. Elsewhere,
horizontal workspace tabs use a 4px bottom margin through the shared strip
mixin. Direct settings navigation uses the same compact list-panel gap.
The shared reference lookup status occupies a layout row only while it
renders inline feedback, so idle or shell-only loading adds no gap.
Button dimensions and vertical tab layouts follow
[the shared tabs contract](13/05-accessible-tabs.md).

**Owner general presentation choice, 2026-10-03:** the title card uses the same
surface wash, border, shadow, 8px radius and 3px logical-start primary accent as
the shared filter card. Its padding is 8px/10px, matching the list filter panel;
the existing 64px minimum height, title/subtitle/icon and action layout remain.
`FeatureTitleComponent` consumes `--sigma-filter-panel-background`,
`--sigma-filter-panel-border` and `--sigma-filter-panel-shadow`; it does not
maintain a separate card palette. The background token is resolved in both root
and dark-theme scopes (block 4). The shared component owns white, readable,
shadow-free title cards in print.

Canonical report panels align the direct title's inline edges with the filter
by default, as defined in [block 20](20/02-shell-and-visual-invariants.md#title-filter-summary-and-table-width).
The earlier scoped modifier remains compatible but is no longer required.
Ordinary lists retain their shared 8px inline inset. Full-width tree/settings
workspaces use `sigma-list-panel sigma-list-panel--workspace`; `src/styles.scss`
removes the title host's and workspace filter panels' inline margins so their
edges match the workspace frame, tabs and content cards. Their vertical spacing
and internal presentation remain shared. Account and LinkAccounts opt into this
modifier. Full-width tabbed editors use `sigma-editor-panel--workspace`, with
the same shared title/filter alignment for a direct title and nested tab filters;
OpeningBalances adopts it across all eight tabs. Features add no local width or card
style overrides. This general owner request supersedes the earlier scoped
report alignment decision; source-only evidence is recorded in
[the archived review](../workspace/reviews/Archive/Completed/2026-10-23/SHARED_TITLE_FILTER_CARD_FEATURE_REVIEW.md).

**Equal card widths.** All full-width cards and
region frames on the same layout level in a page share the same available width
and logical start/end edges: title, filters, summary region, content/grid/tree
frame and footer cards. Their shared shell/layout owner supplies one consistent
inline inset. Do not let an extra title margin, double wrapper padding or a local
fixed width misalign a card. Verify both edges at desktop and narrow breakpoints,
in LTR and RTL. Intentional columns and nested cards align within their own
container; when stacked, cards on the same level share its width. Individual
summary tiles retain the shared SummaryCards grid/row sizing; align the whole
summary region with its sibling frames. Apply this rule in new work and subsequent
screen reviews; the present implementation adopts it in Chart of Accounts and
LinkAccounts and OpeningBalances, including title, tab, filter and table frames.

**Tabbed editor body alignment.** The existing
`sigma-editor-panel--workspace` also removes inline padding from nested
`sigma-editor-body` regions through `src/styles.scss`. Preserve body spacing,
flex bounds and internal scroll. Use the shared horizontal tab spacing above.
Its title, top FormSection, tab
strip, active panel and complete summary/footer region then use the same
available width. Do not add `mx-*` to a width100% FormSection host or reintroduce
body inline padding locally: margins plus100% width can overflow and misalign
the card. Purchase Requests adopts the workspace modifier and removes its
type-section margin. Existing workspace consumers inherit this shared rule;
ordinary editor body padding remains8px. Individual summary tiles and nested
tables still use their own shared layouts; this rule aligns sibling region
edges, not every nested box to the outer page. Verify all tab choices and both
logical edges at narrow/intermediate widths, LTR/RTL and themes; source review
does not certify visual acceptance.

The optional shared `sigma-list-summary` placement class on SummaryCards uses
8px logical inline margins to match ordinary list title/filter/table; direct
workspace children use zero margins. Budget adopts it without changing card
internals or values. Other SummaryCards placements keep their existing bounds.

Import `PrimaryActionButtonComponent` in the standalone feature and use the
shared primary action from block 24. The feature supplies translated content
and behavior; it does not recreate primary-button markup or styling.

**Responsive title actions.** Every
FeatureTitle keeps title and actions on a wrapping row at <=650px. The title
uses a flexible120px basis and the bounded action group wraps only when the
available space cannot contain both. Preserve translated labels, icon, action
order, handlers and RTL/theme; never hide Add or replace its accessible text to
fit. This supersedes the earlier Leave/Holiday-only opt-in; no
`responsiveActions` input or feature binding is required. Shared
PrimaryActionButton owns the small-screen sizing in UI24; features add no CSS.
Apply UI29's responsive consistency matrix at650 and both neighbouring sizes,
intermediate/narrow widths, long EN/AR titles and all projected actions.

The title sits in the shared list shell (block 1); a feature adds no page, panel or header
class of its own:

```html
<section class="sigma-list-page">
  <div class="sigma-list-panel">
    <header class="sigma-list-header">
    <app-feature-title
      [title]="'companyPartners.title' | translate"
      [subtitle]="'companyPartners.manage' | translate"
      icon="bi bi-buildings"
    >
      <app-primary-action-button
        [label]="'companyPartners.addNew' | translate"
        (pressed)="openCreate()"
      />
    </app-feature-title>
    </header>
```

The solid title-icon tile is owned by `app-feature-title`. Its glyph must be
explicitly white by targeting the nested `i` element; feature pages must not
recreate or override that styling. The same explicit-white rule applies to the
icon inside the solid Create button.

A screenshot-confirmed Create action is a functional requirement, not optional
decoration. Do not omit it merely because the write contract is initially
missing, and do not ship it as a disabled or nonfunctional placeholder. When
backend work is in scope, finish Phase 1 and freeze the Add contract before
wiring the editor and enabled Save action. When backend work is outside scope,
record the Add contract as Missing and report the feature blocked instead of
silently changing the demonstrated workflow.

**Check:** icon set · title and subtitle translated · Create inside
`app-feature-title` · shared inline edges match sibling cards/frames (ordinary
list 8px inset; full-width workspace modifier; report default) · 8px bottom margin
below · white glyph in the
solid title-icon tile · white glyph on the solid Create button.

---

