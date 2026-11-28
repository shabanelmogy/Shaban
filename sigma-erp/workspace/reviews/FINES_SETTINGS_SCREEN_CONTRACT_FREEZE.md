# Fines settings screen contract

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Administration Settings → Fines; traffic files and tenant fines configuration |
| Evidence | Owner's screenshots 1.PNG, 2.PNG, and 3.jpg, 2026-11-22; Speed guide §12, dated C0431 and C0430; no equivalent policy in the pinned Odoo rental index |

## Evidence and decisions

| Evidence | Confirmed workflow and implementation decision |
| --- | --- |
| 1.PNG and C0431 | Traffic Files opens first within the existing routed Settings page. It lists File ID, State, RTA Username and row Actions. Speed confirms View, Edit and confirmed Delete, with optional Company Code controlled by the fines flag. Treat the sample rows as evidence only. |
| 3.jpg and C0430 | Use one shared dialog for Create, View and Edit. File ID is a required trimmed identifier of at most 50 characters, retaining leading zeros. State has no default and uses Abu Dhabi, Dubai, Qatar and Oman, matching the owner's options. Dubai alone accepts optional RTA username and write-only password. On Edit, blank password preserves the current value for Dubai; switching to another state clears Dubai credentials. Company Code is optional and omitted on write when its field is hidden. |
| 2.PNG and C0431 | One Fines Settings tab and one Save for downloading authority, explicitly added/removed TAMM user rows, billing, supplier and Mawaqif authorities, month-end posting preferences and processing preferences. Use compact section headings and matching icons. Persist choices for this tenant. Portal login, data sharing, posting and fee calculations belong to separately reviewed operational workflows. |
| Archived proposal | This request confirms all four visible states for Traffic Files. The proposal to limit a later downloader to Dubai and Abu Dhabi is a separate integration decision. |
| Current source | The old Angular /fines service has no matching API and Edit sends POST. Replace it with TrafficFile CRUD. The existing SettingsFinesModel owns settings because it already models the complete group and its child rows; this screen uses a tenant singleton Mine contract. FineSettings and FineDownloadSettings are separate legacy models with no use in this screen. |

## Shared contracts

* Existing route /Settings/finesSettings keeps the tenant administrator boundary. Both new APIs are administrator-only; use tracked tenant-scoped repository reads and current tenant validation. No ordinary-user actions or wider permission changes.
* TrafficFile CRUD uses GET, POST, PUT and DELETE /TrafficFile (base conventions, DELETE query id). The list defaults to newest first and supports base paging; list and detail expose id, fileID, state, rtaUserName and companyCode. The latter is displayed conditionally. Write-only rtaPassword plus the public editable fields form Add/Update; only Update adds id. State wire values are Abu Dhabi=1, Dubai=2, Qatar=3, Oman=4. Per-tenant state plus trimmed fileID is the unique active business key. Null/omitted companyCode on Update preserves it; an empty string explicitly clears it. Use ASP.NET Data Protection for RTA passwords with the TrafficFile-specific purpose; credentials are never returned.
* GET /SettingsFinesModel/Mine returns Result with null or a detail containing the settings flags and editable values plus userMappings [{ userId: number, hasUaePass: boolean }]. PUT accepts the same settings values with userMappings [{ userId: number, uaePass: string | null }] and removedUserIds: number[]. Removal is explicit; a blank replacement keeps the existing secret and a new mapping requires a value. Store UAE Pass as a protected write-only value with a settings-specific purpose. A tenant User can be bound once. The options endpoint GET /SettingsFinesModel/Options returns Result of { users: [{id,name}], suppliers: [{id,name}] }, using this tenant's non-deleted User and Supplier rows. Supplier ID is nullable; validate it on save.
* Settings wire values: finesDownloadingAuthority is EVG or TAMM (initial TAMM), surchargeType Fixed or Percentage (initial Fixed), surcharge 0..999999999999.9999 (initial zero, up to four decimals), invoiceType ClubWithRental or Separate (initial Separate), cutOffDate an optional ISO calendar date, fineAuthoritySupplier a nullable numeric Supplier ID, mawaqifFinesAuthorities an optional comma-delimited text, userMappings initially empty, all flags initially false. Wire flags are adjustKnowledgeFee, downloadFinesOriginalAmountInsteadOfDiscounted, dontPostIgnoredFines, dontCreateReceivableOnStaffForOperationalNRMs, dontCreateReceivableOnWorkshop, dateAsPostingDate, makeAllPostingGroupsOptional, shareFinesPDFs, reDownloadDiscountedAbuDhabiFines, reDownloadLateChargesAbuDhabiFines, processFinesInSpeedData, autoProcessAfterDownloading, downloadAbuDhabiFineDescriptionInEnglish, downloadPayableBlackPointsFinesAsUnPayable, enableCompanyCodeInTrafficFile, downloadDubaiFinesDescriptionInEnglish. These names retain existing Sigma fields plus the missing original amount flag. Existing lower-camel JSON naming applies.
* General settings save and traffic-file mutations remain independent. A confirmed discard protects the workspace and dialog. A settings write does not refresh traffic rows; the successful enableCompanyCodeInTrafficFile value controls visibility separately from unsaved draft. A traffic-file write refreshes only the traffic list.

| Concern | Owning block | Reference and shared owner | Target |
| --- | --- | --- | --- |
| Settings shell and compact sections | UI1/02 and Screen 06 | Link Accounts, SettingsGroupTabs and FormSection | Separate tabs, one settings body scroll, fixed actions and icons on visible sections. |
| Traffic list and dialog | UI5/6/7/9/13 and Screen 01 | Workshop Job list, DataTable, EditorDialog and ConfirmationDialog | Base-paged list with public columns and stable row ID; shared controlled editor and delete. |
| Mapping rows and lookups | UI14/16/17/19 | EditableRows / shared field controls, DatePicker and SettingsGroupTabs | Tenant options, duplicate validation and a single write. |
| Persistence | BE13/16 | BranchService, Darb, settings helper and tenant transaction lock | Ordinary traffic file entity and a tenant singleton settings aggregate. |
| Authorization and request lifetime | UI26/28, BE9 | Settings route and administrator endpoint filter | Same tenant boundaries, independent request state and stale-response handling. |

## Implementation reconciliation

The routed Fines workspace now opens Traffic Files first, with a separate
Fines Settings tab and fixed settings Save. The list uses DataTable with
server paging, sorting and supported column filters. The list VM contains
id, fileID, state, rtaUserName and companyCode; id owns actions and company
code is visible when the saved setting enables it. The public details and
editable dialog share EditorDialog. Existing SettingsGroupTabs gained an
opt-in bounded panel so the grid owns scrolling and the settings panel can
scroll independently. Compact FormSection headings retain their icons.
EditableRows owns binding row addition, duplicate detection and removal
confirmation. The bilingual in-app guide documents both save paths.

The old /fines transport was replaced with TrafficFile. The existing
settings aggregate exposes tenant Mine and scoped user/supplier options.
Directional AutoMapper projections omit RTA passwords and expose only
whether a TAMM mapping has a saved credential. The shared settings helper
stages the tracked scalar edit and explicit mapping removals for one save.
Traffic files and the settings aggregate use the tenant transaction lock and
filtered unique keys. No download, fee calculation or accounting posting
logic was introduced. The former standalone mapping transport has no source
consumer; settings now own mapping reads and writes.

The route makes one direct traffic-list read and one direct settings read.
Options load when Fines Settings is first opened. Traffic mutations refresh
the list, settings writes update the saved company-code visibility, and
switching tabs preserves drafts. The reference lookup cache is not used for
these tenant settings and options. Query timings and live visual checks
remain pending.

### Experimental schema

Applied 20261122140029_CompleteFinesSettings to the verified Sigma
experimental database db_a82a9c_sigmaoperations1, from the applied
20261121213704_CompleteDarbSettings baseline. The two settings tables were
empty. The generated EF SQL was reviewed before execution. A guarded
transaction verified the database, baseline and emptiness. The first
sqlcmd invocation rolled back because filtered indexes require
QUOTED_IDENTIFIER; the retry set the required SQL session options and succeeded.

Verified one migration-history row, three filtered unique indexes, the
trusted parent foreign key, and the typed state, supplier, user, date,
surcharge and original-amount columns. The new SettingsTrafficFile table
and both settings tables have zero rows. The two external-to-EF legacy
traffic tables each still have their existing row. Neither table was changed,
and no sample rows or credentials were seeded.

### Executed checks

- Angular development build, `npm run build -- --configuration=development --output-path=<isolated path> --progress=false`, exited successfully.
- Angular scoped Karma run, `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=<isolated spec config> --include=<traffic-file spec> --include=<configuration spec> --progress=false`, passed 9 tests. ESLint on 16 changed Angular TypeScript and HTML files exited successfully.
- The ServerAPI built during EF scaffolding and the scoped test build. `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --artifacts-path <isolated path> --no-restore --filter "FullyQualifiedName~TrafficFileContractTests|FullyQualifiedName~FinesSettingsPersistenceTests|FullyQualifiedName~SettingsCommonPersistenceTests|FullyQualifiedName~SettingsWorkspaceAdminEndpointTests"` passed 112 tests. The earlier tenant fixture was seeded under the caller's identity and correctly failed the duplicate check. The rerun seeds under the other tenant and verifies the intended isolation. The compiler reported no errors.
- EF has-pending-model-changes reported no pending changes. Documentation references and scoped whitespace checks passed.
- Visual verification in live English, Arabic and narrow desktop layouts remains pending. Live portal and accounting workflows are outside this screen contract.

Suggested commits are `Complete Fines settings workspace` (Angular),
`Persist traffic files and tenant fines settings` (backend), and
`Document Fines settings contract` (documentation).

## Settings tab layout follow-up

The owner requested clearer internal organization for Fines Settings. The
existing Fines Settings entry keeps one form and one fixed Save. Three
subtabs expose Downloading (EVG/TAMM access, mappings and download rules),
Billing and Posting (surcharge, supplier, cutoff and month-end posting)
and Processing (automation, sharing and company code). Downloading opens
first. Switching tabs retains all draft values and makes no requests.
Validation activates the tab containing the first invalid field before focus.

| Concern | Owning block | Reference and shared owner | Target |
| --- | --- | --- | --- |
| Nested tabs and draft ownership | UI1/02, UI13/05, Screen 06 | Document Number and Link Accounts, SettingsGroupTabs | A bounded parent panel contains the shared tab group. Only its body scrolls, with Save outside. |
| Fields, validation and focus | UI1/02, UI19, UI27 | FormSection, FieldError, SettingsGroupTabs.revealControl and focusField | Compact heading icons, existing typed controls and explicit tab selection before focusing an invalid field. |

The bilingual in-app guide and the field catalog describe the revised groups.
The Angular development build succeeded. Both scoped Fines component suites
passed all 11 tests, including cross-tab draft retention, one save and
validation tab activation. ESLint passed on all seven affected HTML and
TypeScript files. The field catalog reference check and scope review passed.
Live visual acceptance in Arabic, English and narrow layouts remains pending.

### Downloading compact layout

The owner requested a shorter Downloading tab. Keep both authority fields
visible in the same responsive row, use three columns for download rules
when the pane is wide, and show TAMM mappings in a separate FormSection
disclosure. The mapping table starts collapsed and opens for invalid mapping
rows before focus. Closing the section keeps the draft. UI1/02 owns the
bounded shared scroll region and the compact heading style. The content
can scroll inside that region when an expanded collection or a short
viewport needs additional space to keep every field reachable.

Verified with the Angular development build, all 12 scoped Fines tests,
ESLint on six Angular TS/HTML files, and the documentation reference check.
Live viewport verification is pending.

### Downloading vertical sections

The owner requested vertical navigation inside Downloading. Select Download
Settings first for the authority fields and download rules. Keep TAMM User
Mappings in its own selectable panel directly below Download Settings in the
vertical navigation. Use the Document Number reference composition,
sigma-settings-sections and EditorTabs (UI1/02 and UI13/05). Both panels
remain mounted on the single settings form with a fixed Save. A mapping
validation issue opens Downloading and selects TAMM User Mappings before
focus. The shared content pane scrolls if its visible panel exceeds the
available height.

The Angular development build passed. The two scoped Fines component suites
passed all 12 tests, including vertical navigation, draft retention and mapping
validation. ESLint passed on six changed HTML and TypeScript files, and the
documentation reference check passed. Live visual verification is pending.
