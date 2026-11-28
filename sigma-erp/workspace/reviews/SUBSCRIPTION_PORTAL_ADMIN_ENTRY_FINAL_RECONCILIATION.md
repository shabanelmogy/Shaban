# Subscription Portal Administrator Entry Reconciliation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Subscription Portal Administrator Entry](SUBSCRIPTION_PORTAL_ADMIN_ENTRY_CONTRACT_FREEZE.md) |

| Area | Source result and decision |
| --- | --- |
| Sign-in | The existing Angular sign-in uses the operations permission to select the dashboard for a default entry. Explicit internal return targets and route guards still apply. |
| Operations | The dashboard puts the Create company and admin action in the feature title. The sidebar uses the existing permission-filtered navigation. The main area includes recorded KPIs, status counts with comparative bars, subscriptions by plan, and the existing company, registration and quote populations. Registration status links use the existing queue filter. |
| Design | The responsive layout uses the existing portal title, theme mechanism, workspace and accessible text. The new palette is scoped to the dashboard. The visual hierarchy is informed by [Carbon's dashboards](https://v10.carbondesignsystem.com/data-visualization/dashboards/) and [shadcn dashboard examples](https://ui.shadcn.com/blocks/dashboard). No screenshots were supplied. |
| Data contract | The existing overview API and population rules apply. Visual bar widths are a comparison of the returned status counts. The plan table stays Plan, Active and Trial, from name, active and trial with id as row key. No mapper, schema, financial calculations or write-contract changes apply. |
| Guide | The bilingual in-app guide at /admin/guide and the portal README explain the main action, counts and filtered queue. |

Discovery, integration and reconciliation applied. The UI consumes the previous report contract, so no backend implementation, CRUD or financial phase applied. The existing overview request remains a direct uncached operational read. It still refreshes on entry or on request. The redesign adds no additional HTTP or database queries. Target observed timing and visual acceptance remain owner verification.

The existing local non-tenant test account was matched to exactly one Identity row in LocalDB database SiGmaSecurityPortalDev. Security's ignored local configuration gained one existing Administrator grant for it, and Security restarted on port 7120. No Identity rows were changed. The existing development seeder populated previously empty LocalDB database SiGmaSubscriptionPortalDev with one product, one edition and two plans. A read confirmed the free Fleet Evaluation plan. The ERP provisioning target at port 7178 was not listening, and no tenant-registration write or ERP handoff was exercised in this task. No remote or production data was used.

| Check | Result |
| --- | --- |
| Angular production build | `npm run build` passed. The final dashboard component styles are within the existing budget. |
| Routed tests | `npm test -- --watch=false --include '**/operator-entry.spec.ts'` passed 14 tests. The new entry and filtered-link assertions initially failed on the old implementation. |
| Lint and recipe drift | Scoped ESLint passed for six touched TypeScript and template files. All eight recipe drift checks passed. |

Suggested portal change summary: `Make the platform dashboard the administrator landing page`. Suggested documentation commit: `Record platform dashboard design and local test setup`. No commits or deployments. Source dimensions were scoped to the standalone Customer Portal workspace, which has no Git root. No subagents or browser automation were run.
