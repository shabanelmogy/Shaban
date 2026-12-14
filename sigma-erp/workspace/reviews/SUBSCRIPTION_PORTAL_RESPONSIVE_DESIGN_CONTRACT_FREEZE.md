# Customer portal responsive design

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

The owner requests a cross-cutting SaaS presentation for the public site and operator portal at phone and desktop widths, with browser review. The existing public, operator, refresh/theme, workspace design and screen consistency decisions apply. No supplied screenshots or new business decisions. Existing Speed and Odoo functional evidence remains applicable. No business reference gap arises from styling.

| Surface | Authority and reference | Scope and invariant |
|---|---|---|
| Public and login | UI23–25, 27, LandingComponent, LandingHeroComponent and LoginComponent | Refine brand, navigation, solution imagery, plans, comparison, forms and sign-in. Keep existing anchors, conversion and validation state, published plan reads, sign-in and error handling. |
| Operator shell and dashboard | UI1, 3, 24–27, LayoutComponent, PlatformNavigationService, OperationsOverviewComponent | Keep shared tokens, neutral toolbar, drawer, compact sidebar, permissions, status totals, plan breakdown, links and refresh. |
| Lists and records | UI1, 3, 4, 6, 12, 22, 24, TenantDirectoryComponent, FeatureTitle, PortalPager, StepForm, operator styles | Preserve portal-native tables, list filters, counts, query state, fields, commands, confirmation and draft recovery. Improve layout, mobile reachability, input visibility, status and feedback. Keep guide bilingual. |

The standalone portal owns its own components and PrimeNG preset. The ERP component library is not a dependency. Reuse the existing portal owners instead of copying ERP markup. No change to request, cache, route, permission, action, financial, schema or data contracts. Verify the production bundle, changed templates and components, scoped specs, browser layout and navigation in both languages with isolated data. Rollback is limited to presentation files and copy.
