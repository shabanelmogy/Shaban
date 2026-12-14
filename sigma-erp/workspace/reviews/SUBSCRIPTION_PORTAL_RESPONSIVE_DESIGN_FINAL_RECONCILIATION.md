# Customer portal responsive design reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Responsive design freeze](SUBSCRIPTION_PORTAL_RESPONSIVE_DESIGN_CONTRACT_FREEZE.md) |

## Scope and decisions

The presentation work covers 64 modified files and two new files in SigmaBackend/SiGmaCustomerPortal. The Shaban documentation repository contains the freeze and this handoff. Prior public, operator and directory contracts still own the business requirements. No owner screenshots, new domain decisions or conflicting API requirements. Existing functional evidence was retained without a new Speed or Odoo investigation. The local documentation root was resolved on G because the workspace link still targets F.

| Scope | Final source and verification |
|---|---|
| Discovery and contract freeze | Reviewed public, administration, overview, collections, routed details, guides and form owners. All eight recipe checks passed. No data preparation or migration required. |
| Shared presentation | Global styles own both modes and logical spacing. The new sigma.svg mark appears in the shared brand and browser tab. Layout keeps its navigation search, sidebar, mobile drawer, language, theme and logout. |
| Public and sign-in | Landing components, journeys, plans and quotes share responsive sizing. Mobile navigation closes on exit or Escape. Fragment offsets account for the toolbar. Trial, quote and plan builder hide the final action until review. Login uses the existing fleet image. The missing route retains both destinations. |
| Lists and registers | Ten filter forms project into the new PortalFiltersComponent. Compact or short viewports use native popovers and a visible applied indicator. Normal desktop forms stay inline. Existing query state, validation, empty states, page counts, table columns, record links and eligibility remain with their original owners. Company, Address and Status still use company, subdomain and status plus id for navigation. Subscription columns still use company, plan, status, endDate and nextBillingDate plus id. No grid or ListVM contract changes. |
| Operator detail and reports | Operations overview groups the plan table and a proportional SVG status ring. Visible count labels and loading/error semantics remain. Shared workspace styles, input controls, record surfaces, steps, dialogs, status and pager cover registration, catalogue, subscription, finance, quotes, inventory, audit and usage. Home uses existing permission-aware navigation icons. |
| User guide | The existing /admin/guide entry in RegistrationGuideComponent uses FeatureTitle and the bilingual operator vocabularies to describe phone navigation, filters and table scrolling. |
| Exclusions | No server, AutoMapper, calculation, database, access, route, cache, API, payload or domain transition changes. No extra reads or writes. View/create/edit/delete SQL timing was outside this UI task. There is no evidence for new indexes. No subagents, unrelated changes, full test suites, Graphify, commits, push or deployment. |

## Verification

| Check | Result |
|---|---|
| Production | npm run build -- --output-path=../.codex-build/portal-responsive-1213 passed, initial bundle 532.96 kB. |
| Tests | npm test -- --watch=false with explicit includes for 15 affected UI and route specs passed 79/79. The installed Node 26 required NODE_OPTIONS=--no-experimental-webstorage to use the test DOM's storage. VITEST_MAX_WORKERS=2 was set on the final run. |
| Lint and diff | eslint --max-warnings=0 on 45 changed or new TS and HTML files passed. Reviewed portal changes, untracked files and documentation separately. git diff --check passed. |
| Browser | Headless Chrome with isolated API fixtures, 297 layout assertions per configuration in Arabic light and English dark, 594 total, zero flagged cases on final runs. Checks covered document and selected container widths and available results height. Interaction checks included mobile navigation, slide controls, comparison, form steps, drawer, search persistence and validation, card view, record navigation and dialogs. No hosted calls or real accounts. |
| Phones | Widths 320–430 including 320x568, stacked forms, compact controls, two-column metrics, status alignment and plan preview. Tested 812x375 landscape with reachable results. |
| Tablets | Widths including 544/545, 608/609, 640/641, 768/769, 800/801 and 928/929 on relevant surfaces. Checked single-column conversion, public navigation, drawer and workspace transitions. |
| Desktop | Widths including 991/992/993, 1024, 1280, 1366 and 1440. Verified sidebar, multi-column layout and inline filters. Wide tables retain internal scrolling. |

These checks sample layouts and states. Owner acceptance remains for physical devices, actual service data, account-specific permissions and live submissions. Recheck a published plan, company lookup and registration, and review status counts on a real account before rollout.

Suggested application commit — feat(portal): refresh responsive customer and operator workspaces

Suggested documentation commit — docs(portal): record responsive design and browser checks
