# Fields settings workspace

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Settings → Fields. Review the tab, fix confirmed gaps, and update the settings field catalog. |
| Owner request, 2026-11-23 | “راجع الشاشة وظبط المطلوب ووثق فى ملف بيانات الاعدادات” with Fields1–Fields5 |

## Contracts and evidence

| Concern | Decision | Evidence |
|---|---|---|
| Route, layout and access | Keep `/Settings/fields`, the tenant-admin route and endpoint policy, outer entity tabs, inner groups where applicable and one Save action. | UI screen 06, UI1 and UI13; existing Settings layout freeze; Link Accounts workspace and shared EditorTabs; `FieldsSettings.Get/Update` endpoint rules. |
| Read and save | Keep GET/POST `FieldsSettings` and the one-item-per-section list shape. A missing row is represented by editable defaults without a write on GET. The workspace submits only changed sections. Retain the tenant-scoped singleton lookup and one SaveChanges call. Serialize workspace saves in SQL Server using the shared tenant write lock. Keep the database identity if a first-save draft is submitted again. | BE16; `FieldsSettingsService`, `ServiceHelper` and `UnitOfWork.ExecuteUniqueWriteAsync`. Empty lists previously hid all sections and blocked first save. |
| Tenant data and defaults | Preserve existing values. Use Sigma's existing unset state for new settings. Keep the optional agreement expiry value nullable so the existing 30-day fallback still works. | Screenshot tick marks and the example age of 18 are observed values only. Agreement entity, agreement service and opening-balance deposit service own the existing expiry contract. |
| Customer controls | Move minimum age and the existing duplicate-ID and residence requirement switches into Mandatory. Use an integer input for age and expiry, a two-choice Date of Birth/Age radio for the existing flags, and a translated Input choice for the existing broker enum. | Fields1–2, Speed S070, C0431 radio handler, `IndividualCustomerSettings` and `CustomFieldType.Input = 0`. An unset pair remains unset until a choice is made. No new card data capture or validation. |
| PO | Add a section using the ten currently persisted PO options. | Fields3 and existing `POSettings` entity and profile. Hide Description and Add Custom Fields remains a distinct uncovered option. |
| Rental quotation | Expose the seven stored switches through a dedicated workspace DTO. Keep the standalone legacy endpoint and DTOs intact. | Fields4, entity `RentalQuotationSettings`, and its mismatched workspace ListVM. Numeric default validity remains in Common. |
| Consumers and schema | Configuration review and persistence only. No new business effect, permission, migration, seed or posting. Record uncovered reference options and their decisions in the field catalog. | The screenshots and Speed frontend declarations describe visible controls. They do not establish downstream Sigma behavior. |

The local Speed guide source S070 (2026-10-27) explains configured required and
additional fields for customers, vehicles and agreements.
[Mandatory Fields Settings](../../references/speed-analysis/2026-10-27/library/pages/e6f42cdd7be65e58.html)

The dated code reference (2026-10-28, Administration → Settings, R0103, C0431)
declares the Fields save call, the Date of Birth/Age selection and separate
broker enable and type bindings. The pinned Odoo comparison matrix describes the
Contacts, rental and accounting concepts in its own workflow.
[Speed Settings capture](../../references/speed-analysis/2026-10-28/sidebar/24-administration/screens/38-settings.md)
and [Odoo comparison matrix](../../references/odoo-rental/2026-11-02/COMPARISON_MATRIX.md).

## Acceptance

1. Open Settings → Fields in a new subscription and review the entity tabs.
   Edit one company option, save, then edit a second option and save again
   without leaving the page. Reload and check both values.
2. Under Individual Customers, check the Minimum Age location and select Age
   in Additional Fields. Switch entity, return and confirm the selection.
3. Save one Purchase Order and one Rental Quotation option. Reload, confirm
   both values and confirm that the unrelated sections retain their prior
   values.
4. Clear the agreement's default deposit expiry and save. Reload and confirm it
   is still empty. Check both languages and the tab focus order.

## Reconciliation

- Scope followed discovery, contract freeze, configuration read/write
  implementation and final reconciliation. Grid, export, domain actions and
  schema changes were outside the configuration change.
- The actual lazy route renders `FieldsComponent`. The component uses the
  existing page loading service, EditorTabs, SettingsGroupTabs and FormSection.
  The direct tenant-admin settings read has no reference-cache lifecycle.
  Changing tabs issues no request. The saved snapshot advances only on success.
- All 20 sections match the TypeScript model, the outer navigation and panel
  keys. The new controls have English and Arabic labels. The Administration
  guide's existing Fields topic documents first-time editing and section saves.
- The GET adds one singleton lookup for PO, from 19 section lookups to 20.
  The POST skips lookups for omitted sections. Queries stay tenant-scoped
  through the existing repository and one response. No new index or migration
  was required. Request timing and the SQL Server lock are pending runtime
  acceptance.
- Backend build and the three filtered tests passed using an isolated output
  directory. The tests covered first read without inserts, section saves and
  readback, the first-save draft submitted again, and shared settings behavior.
  The workspace's normal output directory was locked by the running API.
- Angular development build, template compilation and ESLint on eight changed files passed. The
  two Fields specs passed using a scoped spec configuration and ChromeHeadless.
  The default spec configuration included unrelated TypeScript errors from
  other features. PrimeNG metadata validation accepted both changed control
  usages.
- Verification used `ng build --configuration development --source-map=false
  --output-path ../.codex-build/fields-settings-angular`,
  `ngc --noEmit -p tsconfig.app.json`, `ng test --watch=false
  --browsers=ChromeHeadless --ts-config ../.codex-build/fields-settings.spec.json
  --include=src/app/modules/Administration/Settings/components/fields/fields.component.spec.ts`,
  and `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj
  --no-restore --output ../.codex-build/fields-settings-dotnet --filter
  "FullyQualifiedName~FieldsSettingsWorkspaceTests|FullyQualifiedName~NotificationsSettingsTests"`.
- The owner acceptance steps above remain pending against the running
  application. No database mutation, full test suite, deployment or commit
  was performed. An independent agent was unnecessary for this coupled
  workspace change.
