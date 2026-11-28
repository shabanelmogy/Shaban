# Vehicle Expense Report account selection

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-24 |
| Scope | Tier M · Settings UI06 / BE16 and Vehicle Expense summary UI07 / BE17 |

The request “راجع التقرير وظبط المطلوب” supplies two Settings screenshots. Image 2 shows the Vehicle Expenses tab, expense account codes and names, and selected/unselected accounts. Image 1 shows the Save action and the continuation of the list. The owner subsequently limited candidates to expense accounts (“اعتقد مش لازم نعرض كل الدليل ممكن نعرض بس حسابات المصروف”) and confirmed the summary rule (“يقتصر على المحدد، والاختيار الفارغ يعرض كل الحسابات”). The selected IDs in the screenshots are examples, not tenant defaults. The settings layout follows Sigma’s shared workspace rather than the reference hierarchy.

| Concern | Owner and evidence | Decision |
|---|---|---|
| Settings shape and controls | UI06, UI1, UI16; Link Accounts workspace and shared settings form, FeatureTitle, StateMessage, primary action and PrimeNG Checkbox owners | `/Settings/vehicleExpenses`; fixed Save, scrollable checkbox list, account code and name. Only the tenant’s active posting expense accounts are selectable. |
| Read and write contract | BE16 singleton, Settings workspace access freeze, ServiceHelper | `GET VehicleExpenseSettings/Mine` returns `{ accounts: [{ id, code, name }], accountIds }`. `PUT VehicleExpenseSettings/Mine` replaces `accountIds` atomically. IDs are positive, deduplicated and sorted; invalid, foreign, deleted, inactive, parent and non-expense references are rejected. An explicitly empty list clears the restriction. |
| Ownership and safety | UI26 and BE9; existing workspace prefix and TenantAdminOnly HTTP metadata | Tenant administrator only for settings endpoints. Company-wide policy is read internally by the existing report, whose own grants and branch visibility still apply. |
| Persistence | BE16 singleton, scoped write lock and unique index | Store stable IDs in a dedicated tenant singleton with an empty list for a new setting. The migration creates the table without backfilling tenant data. |
| Summary read | Existing Vehicle Expense contract, BE17 and UI20; existing report service shared by Read, Print and Export | When saved IDs are nonempty, restrict both account rows and contributing ledger lines. A missing setting or empty list follows the current report contract, including zero rows for unused leaf expense accounts. Preserve dates, posted/voided rules, vehicle attribution, currency, permissions and the detailed report. IDs which become invalid are not selectable; they do not cause a nonempty policy to expand to all accounts. A subsequent Save can clear them. |
| Loading and guide | UI22/UI28; AdministrativeDefinitionSession, LoadingService and Settings guide reader | One routed read loader, cancellable read on access or session change, independent write, local feedback and unsaved exit confirmation. Direct policy read, no reference-cache registration. |

Reference order: Speed guide 2026-10-27 sections 16 and 17 describe reporting and settings. The 2026-10-28 Settings cycle C0431 reads Expense-category accounts and saves checked account IDs under `AdvanceSettings.VehicleExpenseAccounts.ExpenseAccounts`. The Expenses cycle R0424/C1083 calls a report endpoint with date filters; it does not expose the server-side relationship. Odoo 19 Fleet Cost Analysis describes contract/service costs and grouping, with no equivalent account-selection policy. The confirmed Sigma rule comes from the owner.

## Amendment — Expense accounts at the end of each branch

The owner requested only terminal accounts that accept transactions on
`/Settings/vehicleExpenses`. For this tab, BE16 and UI16 retain the shared
`VehicleExpenseSettingsService.SelectableAccounts` predicate for reads and saves.
A selectable account must be an active expense account with child creation
disabled and no non-deleted children in the same tenant. Account hierarchy
depth may vary by branch. This uses the same child-existence rule as budget
eligibility in `AccountSelectionPolicy`. The account tree validator and
journal service own account structural and posting rules. The report's shared
predicate still applies when saved IDs restrict the summary, and an empty
selection keeps the existing report scope.

The regression reproduced the extra parent in the old lookup. The scoped
build and test run passed 23 of 23 after the fix. It used
`dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj`
with filters for `VehicleExpenseReportTests`, `VehicleExpenseTypeReportTests`,
`VehicleExpenseReportPermissionTests` and `VehicleExpenseTypePermissionTests`.
The Administration guide topic was updated in English and Arabic. Scoped
Angular compilation through `ngc` and ESLint on `settings-topics.ts` passed.
Owner verification in the running Settings tab remains pending.

Suggested commits for this amendment are
`fix(settings): restrict vehicle expense choices to posting leaf accounts`
for the backend, `docs(guide): clarify eligible vehicle expense accounts`
for the frontend, and `docs(sigma): record the terminal expense account rule`
for the documentation repository.

## Implementation reconciliation

- Settings route and tab use the existing administrator workspace. The typed form uses the shared settings scroll region, compact section, PrimeNG checkboxes, fixed Save footer, state messages, and discard confirmation. The success toast remains interceptor-owned. The settings endpoints expose only the account fields and IDs the form consumes.
- `VehicleExpenseSettingsService` uses the singleton upsert helper and a tenant-scoped write lock. `VehicleExpenseSettingsProfiler` maps the write DTO to the stored account IDs. The settings lookup and Save share the posting-account predicate. The report reads the policy directly and applies it before validation and aggregation. Print and Export call the same summary service. The detail report uses the original report-scoped account query.
- Discovery, contract freeze, settings write, report selection, route integration, and source reconciliation were applied. No separate domain action or posting change was required. The report adds one tenant-indexed settings read and applies the account predicate in the existing aggregation query. The settings editor loads one selection and one option list. SQL timing and live report output remain pending owner acceptance.
- Migration `20261124062032_AddVehicleExpenseSettings` was applied on the verified experimental `db_a82a9c_sigmaoperations1` database using its reviewed EF SQL. Verification found the migration history row, required `AccountIds` column and filtered unique subscription index. The new table contained zero rows. The first attempt rolled back when SQLCMD created the index with `QUOTED_IDENTIFIER` off. The verified retry enabled that setting and ran only the named migration.
- The bilingual Administration and Reports guide topics document the route, selection, empty selection and output behavior. Owner acceptance can save two expense accounts, refresh the report and compare display, Print and Excel, then save an empty selection and refresh again.

## Verification

- Angular application template/type compilation passed with `ngc -p tsconfig.app.json --noEmit`. ESLint passed on all 11 changed TypeScript/template files, and PrimeNG metadata validation passed for Checkbox. The generic Karma TypeScript configuration encountered unrelated Purchase Request and login specifications. A temporary settings-spec-only configuration built successfully and both component tests passed in Chrome Headless. No live Sigma screen was opened.
- The final shared-workspace build `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore -m:1 -p:UseSharedCompilation=false` passed with zero errors and 15 warnings outside the changed files. An earlier workspace attempt was blocked by concurrent unrelated Workshop edits. The isolated .NET test target reported 22 passed and zero failed for the report summary, report detail and their permission tests. The actor fixture is restored at each test entry to avoid AsyncLocal request loss, and the seeded currency supplies the required decimal name. These tests do not measure live report SQL or exercise the settings write lock against SQL Server.
- Suggested commits: frontend `feat(settings): configure vehicle expense report accounts`; backend `feat(reports): apply vehicle expense account selection`; documentation `docs(sigma): record vehicle expense selection contract`.
