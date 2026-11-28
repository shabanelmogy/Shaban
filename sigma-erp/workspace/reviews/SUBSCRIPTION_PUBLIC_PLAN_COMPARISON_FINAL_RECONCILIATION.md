# Public Plan Comparison Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_PUBLIC_PLAN_COMPARISON_CONTRACT_FREEZE.md |

| Concern | Result |
|---|---|
| Entry and state | The existing landing view shows Compare checkboxes when it has at least two published plans. It limits the selection to two and displays the matrix in catalogue order with a jump link. Deselecting a plan restores the remaining options. No selections persist beyond the current catalogue load. |
| Fields | Plan names identify the columns. Billing frequency and support use the existing localized vocabularies. Vehicles, users, branches and drivers display exact loaded limits. Null means unlimited. Missing values and previews are marked Not listed. Trial days retain a recorded zero. Curated feature names come from the public response. |
| UI ownership | `LandingComponent` owns selection, the existing plan card owns the native checkbox, and `PublicPlanComparisonComponent` owns the inline semantic table. The table uses scoped logical styling and the portal's theme tokens. Row and column headers, the live selection status and a keyboard-focusable horizontal scroll region follow the public landing shape. No editor, separate report route or duplicated quote form. |
| Quote integration and cost | Comparison links call the existing preference handler using the selected plan. Contact and count entries, validation, in-flight and receipt state retain their existing owner. The matrix uses the one current catalogue response and a maximum of two columns. The route, read service, POST payload, pricing, mappings and schema stay within their established contracts. |
| Guidance | A bilingual instruction on the page explains how to select two plans. The portal README documents the comparison and quote handoff. |

Discovery, contract freeze, presentation, interaction wiring and reconciliation apply. No backend or pricing change, data write, editor, or migration applies to this scope. Speed's quotation guide, the editions route and dated controller, and the pinned Odoo Sales quotation reference provide catalogue and offer context. The existing Sigma public card and the accepted public landing are the presentation owners. No screenshot or subagent was used.

| Check | Result |
|---|---|
| Build | `npm run build` succeeded without warnings. |
| Tests | `npm test -- --watch=false` scoped to the landing quote, public subscription service, quote form and app specs passed all 10 tests. The new comparison coverage includes single-plan behavior, selecting two in a three-plan fixture, published order, explicit unlimited and missing values, recorded zero, translation changes, deselection and transfer into the existing quote form without a new request. |
| Lint and source | ESLint passed for the changed TypeScript and templates. The standalone portal has no Git repository, so its edited paths were inspected directly. The documentation repository's scoped diff was inspected separately. All eight Sigma packets passed the read-only drift check. |

Browser acceptance remains pending for the actual Arabic and English layout, mobile horizontal scrolling, light and dark themes, and keyboard navigation with at least two published plans. No live sites, databases, browser, deployment, commits or pushes were used for verification.

Suggested portal message if placed under version control: `Compare two published plans from the customer landing page`.

Suggested documentation commit message: `Record public plan comparison behavior and verification`.
