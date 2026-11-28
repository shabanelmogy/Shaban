# Forms & Fields settings workspace

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Owner request, 2026-11-23 | “راجع الشاشة وظبط المطلوب ووثق فى ملف تفاصيل الاعدادات”, with screenshots 1–7 |
| Shape | Tier M, UI screen 06, backend pattern 4 settings partitioned by tenant and FormType |

## Evidence and scope

| Evidence | Configuration represented in Sigma |
|---|---|
| 1 and 5 | Individual Customer and Company Driver document choices, add/remove, and Required. Individual has the duplicate driving licence flag. Company Driver has its own required field choices. |
| 2–4 | Company Customer and Supplier document choices. Company Customer also has required fields, required contact designations, additional fields and the duplicate trade licence flag. |
| 6 | Vehicle has five configurable additional fields that can be made required when enabled. |
| 7 | Job exposes three additional fields. |

Speed guide S070 (2026-10-27) describes mandatory and additional field effects.
The 2026-10-28 Administration → Settings capture (R0103, C0431, lines
3764–3867 and 4135–4282) confirms separate saves per form, document add/remove,
duplicate rejection, where optional fields gate requiredness, and a document
sort gesture. The pinned Odoo comparison did not supply a direct equivalent
configuration contract. The screenshots supply control labels and captured
values. The Sigma contact editor owns the designation catalogue.
[Speed S070](../../references/speed-analysis/2026-10-27/library/pages/e6f42cdd7be65e58.html)
and [Settings capture](../../references/speed-analysis/2026-10-28/sidebar/24-administration/screens/38-settings.md)

## Implementation contract

- Keep the lazy `/Settings/formsAndFields` route, tenant-admin requirement and
  discard guard. Keep the form selector above shared settings group tabs and
  one Save action. Use LinkAccounts for workspace sizing, SettingsGroupTabs
  for section navigation, EditableRows for document removal and the shared page
  loader for direct reads.
- Keep `GET FormConfiguration/GetByType/{type}` and the existing detail shape.
  Return a complete configuration for a valid type, including a never-saved
  form, without inserting on read. Include allowed document choices in the
  detail. The four documented form types start with their reference document
  rows, all optional. Vehicle and Job start without documents. The two company
  identity fields and the driver's first name are locked required. Additional
  values start off. The matching required option becomes available when the
  additional option is enabled.
- Use tenant-admin `PUT FormConfiguration/Mine/{type}` to save only changed
  settings by canonical field/document keys. Explicitly list document removal
  keys, upgrade a missing configuration on first save and persist the tracked
  graph once. Apply the shared SQL Server tenant write lock. Return the standard
  Result envelope. The read and write share one catalogue. Parent/child IDs,
  tenant IDs and audit fields are server-owned. No change to schema, accounting
  or operational settings readers.
- Reviewer decision under the owner standing rule. Company contact
  designations use the five options supported by the existing Sigma company
  contact editor, as the examples in screenshot 3 belong to the reference
  tenant. The existing customer custom field type has one option, Input. Store
  field flags and explicit document changes in the existing child collections.
  Speed's document order editor needs a persisted order contract. The current
  workspace uses catalogue order and records the reorder gap.
- Required and duplicate-check flags can be edited and saved. Adding their
  enforcement to business editors requires their own read, lifecycle and
  validation contracts. No visual reproduction of the reference product.

## Source reconciliation

| Concern | Canonical owner | Evidence in the implementation |
|---|---|---|
| Route, active form and layout | UI1, UI13, UI16 and the Link Accounts workspace | The existing settings route lazy-loads FormsAndFieldsComponent. The form selector sits above SettingsGroupTabs in the existing route frame. The group content owns vertical overflow. The document table grows within it. |
| Document actions | UI9, UI10, UI14 and EditableRows | Add, required flag, and confirmed removal for existing rows. Types are unique in the editor and keyed in the request. Omission preserves settings. Changing the type of a row sends an explicit replacement. |
| Read and save lifecycle | UI2, UI22, UI28 and BE16 | Direct reads cancel on form change or access loss. The shared page loader covers reads and saves. Read failures offer retry. Write failures retain the draft and successful writes advance the saved snapshot. |
| Tenant persistence and access | BE8, BE16 and UI26 | The administration route and SettingsWorkspaceAdminEndpointRules enforce tenant administrator access. FormConfigurationService uses a tenant-scoped tracked aggregate and ServiceHelper.UpsertSingleAggregateAsync. The mapper only applies the route-derived form type during staging. The service writes once and holds the existing SQL Server tenant write lock. |
| Query scope | UI29 and BE2 | One HTTP read for the chosen type, loading one tenant root and its three bounded child collections via split queries to avoid multiplying the collections in a join. Existing foreign-key indexes cover child relationship lookups. SQL timing and the root query plan are pending. |
| Guide and settings documentation | Master7 | The bilingual topic is in UserGuide/content/settings-topics.ts and appears under Administration → Users and System → User Guide. The settings field catalogue lists all six forms, defaults, options and the save boundary. |

The scope covered discovery, contract freeze, form editing and save, route
reconciliation and documentation. Grid, export, domain transitions, accounting
and schema changes did not apply. The review used the existing checkout and
the shared component owners. No new component wrapper or agent workstream
was needed.

## Verification

| Check | Result |
|---|---|
| Angular development build | Passed. `ng build --configuration development --source-map=false --output-path ../.codex-build/forms-fields-angular`. The final source also passed `ngc --noEmit -p tsconfig.app.json`. |
| Angular component test | 1 passed. `ng test --watch=false --browsers=ChromeHeadless --ts-config ../.codex-build/forms-fields.spec.json --include=src/app/modules/Administration/Settings/components/forms-and-fields/forms-and-fields.component.spec.ts`. The spec covers initial document display, explicit removal and draft retention on a failed save. |
| .NET build and scoped tests | The build of SiGma.BranchAccess.Tests and its API dependencies passed with existing warnings. 65 filtered cases passed, including three form persistence tests and the new tenant-admin action case. |
| Lint and diff | ESLint passed on seven touched TypeScript and template files. The scoped diffs were reviewed per repository and passed the whitespace check with CRLF allowed. PrimeNG metadata accepted Select and Checkbox usage after replacing the unsupported styling input. |
| Runtime and database | Application acceptance, visual verification and SQL Server timing are pending. The change uses the existing schema. No database migration, database write, full test suite, commit or deployment was run. |

The scoped backend command was `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --output ../.codex-build/forms-fields-dotnet-final --filter "FullyQualifiedName~FormConfigurationWorkspaceTests|FullyQualifiedName~Management_action_requires_tenant_administrator_and_is_not_assignable"`.

## Owner acceptance

1. Open Forms & Fields under Settings. Confirm all six form choices, the
   first-read defaults and the section labels in Arabic and English.
2. For Individual Customer, mark Passport Required, remove Driving License
   and save. Reload, restore Driving License with Add, save and confirm that
   Company Driver still has its separate configuration.
3. In Vehicle, enable Tyre Size and make it required. Disable it again and
   confirm that the required option clears after save and reload.
4. Cancel a form switch with a draft and check that the select and edits stay
   on the same form. Check keyboard navigation, RTL, light and dark themes,
   and the separate load and save error states.

Suggested commits

- Angular `feat(settings): complete Forms & Fields workspace`
- .NET `fix(settings): persist form configuration by tenant and type`
- Documentation `docs(settings): catalogue Forms & Fields configuration`

## Follow-up — document order, 2026-11-23

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | “راجع الشاشة وظبط التعديلات المطلوبة” with screenshots 1–7. Complete document ordering inside Forms & Fields. |

Screenshot document handles and Speed C0431 lines 3840–3868 establish row
ordering. The previous review recorded the gap. Use the keyboard-accessible
move actions of the shared editable table as used by Limousine and Charges.
Keep the explicit removal contract and show column labels in the table's
stacked layout. The server stores zero-based positions on DocumentRequirement.
Unspecified positions use the existing catalogue order. A submitted order
covers the complete set of document keys after the requested adds/removals.
A mismatch (including another editor changing the row set) rejects the save
before any mutation. A write without a new order retains existing positions.
The new column is independent of Cost Center and Payment Gateway migrations.
Form settings enforcement in other business editors requires separate
consumer contracts. The existing Sigma designations and one custom input
type still own their choices.

| Check | Follow-up evidence |
|---|---|
| Source | Existing Settings route, tenant-admin action, EditableRows removal, one loader and tracked aggregate remain the owners. The editable table uses its shared action cells. Pressing Move changes the typed array and transfers focus to a usable move action. Narrow cells use translated column labels. Configured positions use the existing read and write queries. No extra request or index is needed for the eight or nine allowed rows. |
| Angular | Scoped `ngc --noEmit -p ../.codex-build/smtp-frontend.app.json` passed. Both Forms & Fields specs passed in the scoped ChromeHeadless unit-test runner. The order spec failed before the move action was implemented, then passed. ESLint passed on seven affected source files. PrimeNG metadata accepted the Select and Checkbox usage. |
| .NET | The scoped test project and referenced API built with existing warnings. Four cases passed under `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --output ../.codex-build/forms-fields-dotnet-final --filter FullyQualifiedName~FormConfigurationWorkspaceTests`. Coverage includes order readback, rejected stale document sets and explicit removal. |
| Migration | Applied `20261123185422_AddFormDocumentDisplayOrder` on verified Sigma experimental target `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`. The applied baseline included `20261122205828_CompleteLimousineSettings`. The reviewed EF script added nullable `DocumentRequirement.DisplayOrder` and recorded only this migration in one guarded transaction. After application, the column was nullable int, the table retained its one document row with an unset position, and the two unrelated migration IDs remained pending. |
| Guide and catalog | The bilingual Administration topic and the settings field catalogue describe the row arrows, per-form save and reload behavior. |

Owner acceptance remains pending in the running application. On Individual
Customer, move a document using the row arrows, save, reopen and verify its
position. Repeat with a different form and check the Arabic and English
layouts at a narrow width. Requiredness and duplicate-check enforcement in
other screens were outside this follow-up. No full suite, application
automation, commit, push or deployment was run.

Suggested follow-up commits

- Angular `feat(settings): allow document reordering per form`
- .NET `feat(settings): persist form document display order`
- Documentation `docs(settings): document form document ordering`
