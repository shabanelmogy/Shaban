# E-Darb settings screen contract

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Administration Settings, E-Darb account management and tenant configuration |
| Decision source | Owner request “راجع الشاشة وظبط المطلوب” with edarb.PNG, 2026-11-21 |

## Functional evidence and decisions

| Evidence | Capability | Disposition |
| --- | --- | --- |
| edarb.PNG; Speed Settings C0431 (2026-10-28) | Accounts grid: Actions, Authority, User Name, Last Download Date, Active; Create | Keep the existing tenant-scoped account resource. List includes Id, Authority, UserName, LastDownloadDate and Active. The Id identifies rows and actions. Read the complete unfiltered collection in current server order. Translate authority and active status. |
| Speed C0429/C0431; Sigma EDarbSettings | Account create, view, edit and confirmed delete | Use the independent shared editor and confirmation. Default to Abu Dhabi and Active on, preserve Sigma's existing authority choices and allow a nullable last download date. View uses the same public account fields. Password is required on create and write-only. Blank replacement preserves the saved password. Existing delete rules and tenant-administrator permissions apply. |
| edarb.PNG; Speed C0431 lines 91, 1892–1896 and 2590–2604 | Fixed/Percentage; surcharge; invoice; cutoff date; Save | Add persisted surcharge type with Fixed (0) and Percentage (1), using the existing toll charge choices in Sigma. Retain invoice choices, nullable calendar cutoff and surcharge storage precision. Form precision uses four fractional digits. The server accepts zero and enforces decimal storage limits. Fresh settings use Fixed, zero, Separate, blank date and all options off. |
| edarb.PNG and current MasterDarbSettings model | Seven processing switches | Preserve each option and save all seven with billing fields in one operation. Their external/accounting effects and capture of a company code require the separate integration contract. |
| Settings workspace access contract | Tenant administrator | Existing Settings route and EDarbSettings enforcement. Both added Mine actions are registered for the same tenant-administrator boundary. No new permission keys. |

Reviewer decision (owner standing rule): Fixed is the schema default because
the previously stored surcharge was a plain amount with no rate type. Visible
sample account and values are evidence only. No account is seeded. Provider
download, posted charges, company-code storage and accounting transitions
remain with the fines/tolls integration plan.

## Implementation boundary

- Screen 06 routed Settings workspace, Screen 01 dialog, backend pattern 4
  singleton and pattern 1 account CRUD. UI1/UI13/UI16 own the shell, mounted
  tabs and choices; UI6/UI22/26/28 own table, feedback, access and write lifetime.
  Link Accounts is the canonical Settings composition; the adjacent E-Salik
  contract supplies the matching local two-tab workflow and independent account
  editor integration.
- Use shared SettingsGroupTabs, FormSection, FeatureTitle, EditorDialog, date
  entry, confirmation and access owners. Accounts opens first. Settings uses
  one draft with billing and processing sections, and a fixed Save action.
- Master read uses GET /MasterDarbSettings/Mine and write uses PUT on the same
  resource. Preserve GET/POST of MasterDarbSettings for existing callers.
  SingleRowSettingsService with a tenant write lock and a unique active row
  per tenant owns persistence. Existing EDarbSettings routes remain.
- Both reads are direct, without reference-cache opt-in. Initial reads run
  independently with the page progress owner. Load failure requires retry;
  save failure preserves the draft. Account saves show progress in the editor.
  An account change refreshes only the accounts list.
- Resolve backend validation and public read mapping within this feature.
  No provider-side or financial calculations change.
- Reference sequence: Speed Analysis Guide (2026-10-27, sections 17–18),
  Speed Administration → Settings and controllers C0431/C0429 (2026-10-28);
  Odoo pinned 19.0 rental collection (2026-11-02) does not specify Darb.

## Source and database reconciliation

The owner explicitly requested two tabs in the follow-up “قسمهم ال 2 تاب”.
The Accounts tab opens first and owns account commands. The E-Darb Settings
tab renders Surcharge and Invoicing and Processing Options, using one form and
one Save. The Settings route uses the shared dirty-exit confirmation. It does
not refetch either resource while moving between tabs.

| Concern | Reconciled owner and evidence |
| --- | --- |
| UI and grid | Shared SettingsGroupTabs, FormSection, FeatureTitle, ActionButton, EditorDialog and DatePicker. The account table displays Authority, UserName, LastDownloadDate and Active plus Actions. EDarbSettingsListVM supplies those fields plus Id. Rendering uses the adjacent settings table pattern, with no server-side filters, paging or extra table requests from this tab. |
| Access, mapping and writes | Existing administrator route and generic account permissions; explicit admin rules for both Mine actions. Directional maps exclude credentials from public DTOs. The tracked update conditionally replaces the credential and keeps the stored password on blank input. The list is projected in SQL. |
| Settings scope and performance | One direct list read and one direct settings read on entry. UI-only transitions make zero additional reads. One settings upsert uses the canonical tenant write lock and filtered unique tenant index; account mutations refresh the list only. No new charge/ledger calculation. SQL latency and browser runtime remain pending. |
| Schema | Applied 20261121213704_CompleteDarbSettings to the verified experimental db_a82a9c_sigmaoperations1 after checking prior history 20261121203730_EnforceSingleRegistrationSettingsPerTenant and zero duplicate live tenants. Verified one migration-history entry, non-null int column, filtered unique index, and the original row count of one with Fixed mode. No deletes or unrelated migrations. |
| Guide | Administration → Settings, settings-topics.ts, topic settings.eDarb. Both languages cover tab navigation, account commands, credential replacement, optional dates, surcharge and the shared Save. |

## Executed checks

- Angular build succeeded with `npm run ng -- build --configuration=development --output-path=../.codex-build/e-darb-angular --progress=false`.
- All 6 Angular tests passed with `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=../.codex-build/e-darb-ui-verification/spec.json --include=src/app/modules/Administration/Settings/components/e-darb/e-darb.component.spec.ts --progress=false`. They cover tab switching and draft retention, one settings write, zero surcharge, keeping the existing password and delete handling.
- All 86 .NET tests passed with `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --artifacts-path ../.codex-build/e-darb-dotnet --no-restore --filter "FullyQualifiedName~EDarbSettingsContractTests|FullyQualifiedName~SettingsWorkspaceAdminEndpointTests" --verbosity quiet`.
- The ServerAPI build passed with `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --artifacts-path ../.codex-build/e-darb-dotnet --no-restore --verbosity quiet`. Its 15 warnings concern other code.
- ESLint exited zero with no diagnostics on all 11 affected Angular TypeScript and HTML files. Scoped Git whitespace checks passed. The EF model check found no changes since the last migration.
- The PrimeNG metadata server timed out. The installed Angular compiler and the existing Sigma component patterns were used to check component usage.

The owner can verify the live tab as a tenant administrator by editing a
draft, switching tabs, saving and reloading; then checking account View/Edit,
cancelled Delete, RTL, narrow width and dark mode. No live application,
full suites, commits, pushes, deploys or Graphify were used. No subagents
were used because the work shared a single contract and integration path.

Suggested commits:

- Angular: Fix E-Darb accounts and two-tab settings
- Backend: Persist tenant Darb surcharge configuration and trim account responses
- Documentation: Record E-Darb settings contract and verification

## Account editor layout follow-up — 2026-11-22

The owner requested a clearer Create Tolls Account layout. Both settings children
use this title, so the bounded change covers both editors. Create and Edit share
one compact, untabbed form. Account details shows the authority at full width,
then user name and password side by side. Downloads and status contains
the last download date and the Active choice. The fields stack at the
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
