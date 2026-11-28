# E-Salik settings screen contract

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Administration Settings, E-Salik child and its account editor |
| Decision source | Owner request “راجع الشاشة وظبط المطلوب” with esalik1.PNG and esalik2.PNG, plus the settings documentation follow-up, 2026-11-21 |

## Evidence and confirmed behavior

| Evidence | Capability | Source finding and frozen disposition |
| --- | --- | --- |
| esalik1.PNG, Speed C0431 | Account actions, authority, user name, last download, parking download, RTA and Active | Keep the existing E-Salik account store and tenant scope. One complete list, newest ID first, no new filters. List rows use ID, authority, user name, both dates, RTA and Active. Localize visible status and authority labels. Speed also confirms View in the row menu. |
| esalik2.PNG, Speed C0429 | Create account with user name, masked password, last download, RTA and Active | Default Dubai, Active on, RTA off. Preserve Sigma's existing authority choices and optional parking date. Both dates are nullable on both write endpoints. The modal saves independently of the settings form. Edit keeps the current password when the replacement is blank. Password is required on create and write-only in public contracts. |
| esalik1.PNG, Speed C0431 | Surcharge type/value, invoice option, cut-off date, eight switches and Save | Keep all stored fields. Empty workspace defaults to Fixed, zero, Club with Rental, blank cut-off and switches off. Accept zero in both frontend and backend. Fixed and Percentage match the server enum. Preserve four input decimal places. Save upserts the current tenant's row through the settings helper. |
| Existing authorization freeze | Current tenant administrator | Retain `/Settings` prefix access and existing ESalikSettings endpoint enforcement. Register both new Mine actions under the same administrator boundary. Keep existing row Delete with confirmation. |
| Integration evolution plan, Speed guide §17, pinned Odoo reference | Provider download, company-code storage, matching, surcharge calculation, invoice and posting behavior | Separate open integration decisions. The tab stores configuration and account data; the screen request supplies no additional accounting or external processing contract. |

## Implementation boundary

- UI 06 tabbed Settings workspace for the page, using the existing Settings shell, FeatureTitle and FormSection. UI 01 dialog pattern for the independent account editor using EditorDialog and the shared confirmation owner. Single DatePicker recipe for all three dates.
- Backend Pattern 4 tenant singleton for MasterSalikSettings, using the existing shared helper and the transaction write lock to serialize concurrent upserts. Backend Pattern 1 for account CRUD, with a tracked update to keep write-only credentials intact when omitted. No new persisted fields; keep existing E-Salik and E-Darb stores separate.
- The page uses `GET /MasterSalikSettings/Mine` (one result envelope, entity or null) and `PUT /MasterSalikSettings/Mine` (one save). Preserve the pre-existing GET and POST settings routes. The account list and create/edit/delete keep the existing `ESalikSettings` routes. Only Update sends the saved account ID. The server derives the stored authority name and resolves tenant ownership.
- Direct list and settings reads opt out of reference caching. Their initial/retry loading uses the route loading owner, with separate error/retry states. Account saves use the local dialog indicator. A successful account mutation refreshes the account table independently. A failed settings read cannot be overwritten with defaults. A sent save must settle before leaving; dirty drafts use the shared discard prompt.
- Acceptance covers a fresh tenant, zero surcharge, repeated save and reload, nullable dates, failed settings read and retry, write-only password and blank replacement, read-only account view, cancel delete, and administrator-only management. Query timing and browser journeys remain owner verification.

## Source reconciliation

| Concern | Owning implementation and result |
| --- | --- |
| Settings workspace and editor | Existing Settings route and title/section owners. The account editor uses the shared EditorDialog, the three dates use the shared calendar input, and route/dialog discard uses the shared confirmation service. |
| Account grid and payloads | Actions use the row ID. The list DTO matches the authority, user name, two dates, Is RTA and Active columns. The existing base DTO provides the identity. The list projects these fields in SQL and excludes the credential from selection, filters and order. |
| Settings persistence | One tenant-scoped read, then one tenant-locked upsert per explicit Save. The Angular form hydrates the settings envelope and keeps defaults gated until the read succeeds. Two initial requests run independently. An account mutation refreshes only its grid. No schema or data migration. |
| Permissions | Existing administrator route boundary plus actual HTTP rule entries for GetMineAsync and SaveMineAsync. Public account reads and writes remain tenant scoped. |
| Domain decisions | Settings storage only. Surcharge and posting calculations, external download, company-code capture and credential encryption at rest remain with the broader integration contract. Odoo's pinned rental and fleet reference did not fill those gaps. |
| Documentation | Settings README links to the E-Salik field catalog, and the bilingual Administration guide includes the real settings route, account commands and both save paths. |

For owner verification, open the tab as a tenant administrator, save zero and reload, add an account with both dates empty, view it, edit it with a blank replacement password, and cancel a delete. Check narrow, RTL and dark presentation. Measure SQL timing and concurrent saves on the verified experimental target when accepting runtime behavior.

## Executed checks

- The Angular development build succeeded with `npm run ng -- build --configuration=development --output-path <isolated path> --progress=false`.
- All 8 Angular tests passed with `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=<scoped spec config> --include=<e-salik.component.spec.ts path> --progress=false`. The temporary config limits TypeScript to the affected spec because unrelated legacy specs fail compilation under the default test config.
- All 88 .NET tests passed with `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --artifacts-path <isolated path> --filter "FullyQualifiedName~ESalikSettingsContractTests|FullyQualifiedName~SettingsWorkspaceAdminEndpointTests" --verbosity quiet`.
- The ServerAPI build succeeded with `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --artifacts-path <isolated path> --no-restore --verbosity quiet`.
- `eslint <11 changed Angular TypeScript and HTML files>` exited successfully with no diagnostics.

## Suggested commit messages

- `Fix E-Salik settings and account workflows` (Angular)
- `Align E-Salik settings and account contracts` (Server)
- `Document E-Salik settings and account behavior` (Documentation)

## Layout amendment — 2026-11-21

The owner's follow-up requests internal tabs. Use the UI13 settings-group pattern already used by User Management. Open Accounts by default. Put the rate type, value, invoice and cut-off date in Surcharge and Invoicing. Put the eight switches in Processing Options.

| Concern | Owner and decision |
| --- | --- |
| Navigation and scrolling | UI13/05 and UI1, shared SettingsGroupTabsComponent and existing bounded settings content. Three mounted panels have stable keys. |
| Draft and validation | UI13/05, shared revealInvalidSettingsSection and revealControl. One parent form spans both settings panels. An invalid save opens the owning group and focuses the control. |
| Actions | Create appears on the Accounts tab. Both settings tabs use the same fixed footer and save request. Switching tabs makes no requests. |

The Angular development build succeeded using the isolated build command above. All 10 E-Salik component tests passed using the scoped Karma command. Two tests exercise mounted panel switching, one shared save and invalid-field tab selection. ESLint passed on the six changed TypeScript and HTML files. Visual acceptance on narrow screens and in RTL remains pending.

Suggested commits are `Group E-Salik settings into tabs` (Angular) and `Document E-Salik settings tabs` (documentation).

## Combine settings tabs — 2026-11-21

The follow-up owner decision merges Surcharge and Invoicing and Processing Options into one E-Salik Settings tab, with two visible sections. Accounts opens first. The existing settings form retains its draft when Accounts is selected. The fixed Save action and shared validation cover both sections.

The Angular development build, all 10 scoped tests and ESLint on the six changed files passed. The settings reference and bilingual Administration guide describe the two-tab layout. Live visual acceptance remains pending.

Suggested commits are `Combine E-Salik settings tabs` (Angular) and `Update the E-Salik settings guide` (documentation).

## Account editor layout follow-up — 2026-11-22

The owner requested a clearer Create Tolls Account layout. Both settings children
use this title, so the bounded change covers both editors. Create and Edit share
one compact, untabbed form. Account details shows the authority at full width,
then user name and password side by side. Downloads and status contains
the toll and parking dates and the Active and RTA choices. The fields stack at the
shared narrow breakpoint. The existing form and account contracts remain in force.

| Concern | Book block | Reference and shared owner | Target match |
| --- | --- | --- | --- |
| Content-sized editor | UI13 and UI13/08 | shared/components/editor-dialog/EditorDialogComponent | Keep the current padded shell, size, footer, and scroll owner. |
| Group headings and field placement | UI1/02 and UI13/08 | shared/components/form-section/FormSectionComponent and src/styles.scss | Use two compact section cards, the shared two-column editor grid, and shared Boolean rows. |
| Section heading icons | UI1/02 | shared/components/form-section/FormSectionComponent | Use the same compact heading style in the account dialog and settings tab. Pair Surcharge and Invoicing with the receipt icon and Processing Options with the sliders icon. |
| Validation and save | UI10 and UI19 | Existing account editor form and EditorDialogComponent events | Preserve all bindings, validation, defaults, dirty close, and independent account save. |

Source review confirmed the same account controls, labels, and submit bindings.
The in-app guide now uses the new section names in Arabic and English.
The Angular development build passed with
`npm run build -- --configuration=development --output-path=<isolated path> --progress=false`.
All 18 affected component tests passed with
`npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=<scoped spec config> --include=<e-salik spec> --include=<e-darb spec> --progress=false`.
ESLint passed on the seven changed Angular HTML and TypeScript files.
Live visual verification remains pending for desktop, narrow screens and RTL.

The heading-icon follow-up verified four visible compact headings in this
settings child. The 18 affected component tests and ESLint on both changed
templates passed. The generator refreshed Phase 00, 02, 03, 05, and 06.
Their scoped diff changes only the UI1 fingerprint. Packet drift and book
reference checks and the Angular development build passed. Live visual verification remains pending.
