# Workshop — current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Last recorded round | 2026-12-06, Workshop menu review and corrective implementation |
| Current cycle review | [Entry, execution, invoicing and closure](Workshop/WORKSHOP_MENU_FULL_STACK_REVIEW.md) |
| Full review | [WORKSHOP_FEATURE_REVIEW.md](WORKSHOP_FEATURE_REVIEW.md) (225 KB, newest at the bottom) |

Read this first, then open only the needed section of the full review by heading.

## Summary

- Original review and fixes (2026-10-03/04): lists, editors, work orders, tax, numeric inputs and the Job gate pass.
- 2026-10-31 rounds, all source-only: faster workshop vehicle view, vehicle movement-log button fix, work-order tabs with the number separated from the acceptance badge, work-order lines visibility, full movement detail from the eye button.
- October editor round: the Job editor shows five shared tabs for the selected group (details, items, labour, miscellaneous, external work), mounting only the active tab; summary cards moved to the bottom of the workspace; the six sources load independently instead of waiting together.
- December corrections protect the debtor on the Job and its linked invoice, separate a saved invoice from a posted invoice for vehicle release, protect recorded labour, and enable Work Order and Job reads and the frozen estimate routes for granted users. See the current cycle review for verification and open decisions.

## Contracts and plans in force

- [Maintenance plan](WORKSHOP_MAINTENANCE_EVOLUTION_PLAN.md).
- [Workshop menu corrections](Workshop/WORKSHOP_MENU_CORRECTIONS_CONTRACT_FREEZE.md).
- [Labour catalogue and vehicle-service ownership](Workshop/WORKSHOP_LABOUR_CATALOGUE_CONTRACT_FREEZE.md). Applied to the experimental database with a verified three-activity and four-tariff seed.
- [Frontend contract](WORKSHOP_20261009_FRONTEND_CONTRACT_FREEZE.md).
- [Workshop settings contract and verification](WORKSHOP_SETTINGS_SCREEN_CONTRACT_FREEZE.md) covers the Administration tab, saved preferences and open workflow decisions.
- The 2026-10-31 contracts are "عقد …" sections inside the full review, each before its implementation section.

## Phase four · 2026-12-20

The [vehicle list correction](SystemAudit/PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-grid-37) returns the latest accessible visit per visible vehicle before mileage filters and paging. The visit log is unchanged. SQL Express passed locally. The hosted list still showed 15 rows for three vehicles in branch 2.

## Pending

- Runtime, visual and measured open-time checks by the owner.

## Useful sections in the full review

- "Final reconciliation" and "Current scoped file manifest" for the original round.
- تنفيذ تحسين فتح إنشاء المهمة وتبويب تفاصيلها — ٢٠٢٦-١٠-٣١ (current cache and loading table)
- تنفيذ تحسين عرض مركبات الورشة ومطابقته — ٢٠٢٦-١٠-٣١
