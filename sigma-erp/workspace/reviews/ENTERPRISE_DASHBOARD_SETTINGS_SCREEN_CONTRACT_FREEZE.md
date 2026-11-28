# Enterprise Dashboard settings — screen contract

## Review manifest

Tier M, Settings → Enterprise Dashboard. Mode: review and implement. Decision source: the owner's request “راجع الشاشة وظبط المطلوب”, 2026-11-24, with screenshot ED-01. UI shape 06 (routed settings workspace); backend pattern 4 (tenant singleton). The approved presentation reference is Link Accounts; the Settings layout freeze and the directly comparable Vehicle Expenses child own the existing shell and administrative session composition. The recipe drift check passed for all eight packets.

| ED-01 evidence, in displayed order | Sigma pre-change | Confirmed target |
|---|---|---|
| Disable Display of Expired Pre-Auth Deposits | Missing | `hideExpiredPreAuthDeposits`, Boolean |
| Set days in grid based on Charges Calculator | Missing | `useChargesCalculatorForGridDays`, Boolean |
| Show Parking Charges In Agreement Dashboard | Missing | `showParkingChargesInAgreementDashboard`, Boolean |
| Show Contact No In Grid | Missing | `showContactNumberInGrid`, Boolean |
| Show Driver In Agreement Dashboard 2 | Missing | `showDriverInAgreementDashboard2`, Boolean |
| Save | Missing for this tab | Save all five flags together |

Reference coverage: Speed 2026-10-27 textual guide and library catalog did not identify an explanation for this settings tab. Speed 2026-10-28 Administration → Settings (R0103/C0431) does not expose the tab in the captured settings controller. Agreements Dashboard 2 (C0569, lines 24–25 and 688) identifies the contact and parking preferences and a calculator call; C0576 identifies the pre-authorization deposit presentation. The rental/lease cycle and pinned Odoo rental comparison did not establish the missing consumption rules. Sigma's existing operational snapshot, agreement lists and reports have distinct contracts; no source establishes an equivalent Agreements Dashboard 2 surface or a matching expired-preauthorization lifecycle. The five settings' consumption remains pending the corresponding dashboard contract, including the rendered fields, duration source, expiry semantics, and existing permission scope. ED-01 places the settings tab in scope.

## Frozen settings contract

Reviewer decision (owner standing rule): use the screenshot's five unchecked defaults for a tenant with no saved row. Use a dedicated settings singleton through BE16 and the existing tenant-admin workspace policy, since no source defines this settings owner. No existing tenant data is mapped or backfilled. Read returns all five booleans, including a fresh all-false response when absent. PUT requires all five booleans and accepts either value for each. The response is the existing Result envelope. The settings route is `/Settings/enterpriseDashboard`; endpoints are GET and PUT `/EnterpriseDashboardSettings/Mine`. Both actions require the existing tenant-admin boundary. Server tenant context determines the row; request contains no identity. No options or business transitions apply. No accounting, financial, or AutoMapper-derived calculations.

| Concern | Owner and comparable source | Conformance target |
|---|---|---|
| Route, layout, keyboard and theme | UI1/13/23/25/27, Link Accounts, SettingsLayout and VehicleExpenseSettingsComponent | Lazy child, shared settings scroll region and fixed Save, labelled binary checkboxes, English and Arabic |
| Read, save and access | UI2/22/26/28, VehicleExpenseSettingsComponent and AdministrativeDefinitionSession | Direct read, one page loader, inline Retry, one write indicator, dirty-exit confirmation and stale-session fence |
| Persistence | BE16, ServiceHelper and VehicleExpenseSettingsService | Shared read/upsert, one save, unique active tenant row under shared serialized write |
| Performance | Master5, UI29 | One request per load; one per Save with no reload; tenant index covers singleton access; measured timing pending |

Schema decision: create an empty EnterpriseDashboardSettings table with one filtered unique tenant index. No existing table changes.

## Reconciliation

- The Angular route and Settings navigation expose the tab. The typed form and the server DTO share five names, and each has an accessible label in both languages. The shared settings pane and footer own the layout, and the shared page loader owns the initial read. The administrative session fences stale outcomes and route exit uses the shared discard dialog. The screen explains that dashboard consumption is pending.
- The GET and PUT use the existing tenant-administrator checks and the shared singleton helper. Writes serialize per tenant and save once. The explicit two-way AutoMapper maps carry the flags and no client-set identity. There are no financial calculations, dependency lookups, or new cache entries. No shared extraction was warranted for this scalar tab.
- The English and Arabic topic in `UserGuide/content/settings-topics.ts` is included in the Administration guide at `/UserGuide/admin-system`. It covers access, defaults, save, retry, and current availability.
- The owner can open the tab as a tenant administrator, save a mixed selection, return to the tab, and confirm that navigating away from an unsaved edit prompts for discard. Live save, keyboard, RTL, narrow layout, theme, and read timings are pending owner acceptance.

### Applied migration

`20261124092858_AddEnterpriseDashboardSettings` was applied to the verified experimental database `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`, following the applied Broker baseline. The generated snapshot was narrowed to one entity after scaffolding surfaced independent National ID Format and DDA model changes. The reviewed SQL created only the settings table, primary key and filtered unique tenant index and recorded the one migration ID. The transaction verified the five non-null Boolean columns, unique active-tenant index, unchanged preceding migration history, and zero rows. A separate read after commit confirmed the migration entry and empty table.

### Verification

| Check | Evidence |
|---|---|
| Source | Reviewed the owned additions in the Angular, backend, and documentation repositories. Whitespace and conflict-marker checks passed for the scoped changes. The five translation keys match the five controls. The model snapshot adds only the Enterprise Dashboard settings entity. |
| Angular development build | `npm run ng -- build --configuration=development --output-path=../.codex-build/enterprise-dashboard-settings` passed. |
| Angular focused tests | `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=../.codex/tsconfig.enterprise-dashboard-spec.json --include=src/app/modules/Administration/Settings/components/enterprise-dashboard/enterprise-dashboard.component.spec.ts --include=src/app/modules/Administration/Settings/components/settings-layout/settings-layout.component.spec.ts` passed 4/4. The new test failed on the absent route before implementation. |
| Frontend lint | `node node_modules/eslint/bin/eslint.js <10 changed TypeScript/HTML files>` passed. PrimeNG validated the [checkbox](https://primeng.dev/checkbox) usage. |
| Backend API compilation | `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore -m:1` with the temporary scoped migration-designer target passed. The focused test build recompiles the API and test targets with the final migration in an isolated output directory. |
| Backend focused tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -m:1 --filter "FullyQualifiedName~EnterpriseDashboardSettingsTests\|FullyQualifiedName~SettingsWorkspaceAdminEndpointTests"` with the isolated output and scoped designer target passed 114/114. Tests cover default reads without insert, singleton replacement, tenant isolation, required flags and existing endpoint authorization. |
| Owner acceptance | Live browser and API workflow, visual behavior and timings are pending. No live browser automation, full-suite run, commit, push, or deployment was performed. |

This task used one agent. Shared contracts and the source changes were kept under one owner while other settings work was in progress.

Suggested commits

- Frontend — `Add Enterprise Dashboard settings tab`
- Backend — `Persist tenant Enterprise Dashboard preferences`
- Documentation — `Record Enterprise Dashboard settings contract`
