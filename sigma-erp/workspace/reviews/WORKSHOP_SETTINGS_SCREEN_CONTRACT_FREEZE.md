# Workshop settings screen contract

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Request | 2026-11-24, “راجع التقرير وظبط المطلوب”, with WorkShop1.PNG and WorkShop2.PNG |
| Shape | Tier M, UI screen 06, backend pattern 4 tenant singleton |

| Evidence | Source finding and frozen decision |
|---|---|
| WS-1, selected job types | Correct the Date Format label. Use Sigma JobType IDs and translated options. Empty selection is valid. Accidental Service, Breakdown Service and Unit Maintenance in the capture lack Sigma IDs. Keep Window Service and current IDs. New types need a workshop-domain decision. |
| WS-1, existing switches | Keep six editable flags, including IR to PR as captured. Speed R0103 describes PR to PO as a distinct binding. |
| WS-1, missing switches | Show and store the preferences for the insurance report's invoice number, the duplicate-chassis alert and attaching a cost center on job closure. |
| WS-2, Item Price for Job | Store last-purchase price selection, margin percentage, reapplication on issue and price editability. Start new switches off with zero margin. The image shows one configured instance. The settings field accepts a percentage from 0 to 100 with two decimal places. |
| Settings ownership | WorkshopSetting owns this tab. The separate ItemPriceSetting API has no Sigma workshop consumers and stays outside this tab. |
| Operational effects | This slice covers configuration. Job, bill, inventory, reporting and accounting consumers need their own contracts. Speed C1803 shows a duplicate warning and that an empty selection lists all types. Sigma job eligibility, chassis lookup scope, price source and timing, insurance invoice selection, rounding and accounting dimensions remain open. |
| Transport and access | Direct non-cached GET and PUT at WorkshopSetting/Mine. GET returns a saved row or null. PUT updates or creates via the shared singleton in one tenant-scoped save. Keep the Settings administrator policy and existing endpoint surface. |
| View and state | Follow the approved Link Accounts settings shape via UI1 fixed Save and one content viewport. The child needs two form sections. UI16 options use existing Job enum values and translated labels. Reuse shared fields, error/retry, discard confirmation and guide. A failed read blocks Save. A failed write retains the draft. |

Speed's 2026-10-27 text guide and S068/S113 cover the Settings panel and the
workshop product generally. The 2026-10-28 R0103/C0431 settings capture
(selected-type serialization), settings field inventory lines 1256–1271
and Job Card C1803 provide scoped evidence. The pinned Odoo 19 comparison
does not establish equivalents for the workshop-specific controls.

## Source reconciliation

| Concern | Result |
|---|---|
| Route and access | The lazy Workshop child stays in the existing Settings workspace. Its GET and PUT use the existing tenant-administrator API policy and tenant-scoped data access. The route now uses the form's discard decision. |
| Layout and reusable controls | UI1 and UI16 are applied through the shared content viewport, fixed footer, form sections and typed enum options. UI19 validation uses the shared inline error and focus owners. UI22 has one page loading indicator for the initial read and one button indicator for Save. |
| Payload and mapping | Fourteen values flow through the Angular form, the Mine DTOs and the WorkshopSetting model. The existing AutoMapper profile maps the matching names. The entity keeps its existing types and options. No grid or list projection participates in Mine. |
| Requests | One direct GET binds the form. An accepted PUT needs no refresh GET. Both HTTP and business failures have an on-page result. The read is canceled on exit, while a dispatched write settles independently. |
| User guide | Administration guide topic Workshop settings links to the existing route and explains the two sections, percentage precision, Save, Retry and the scope of the saved preferences. |

The active experimental configuration is the latest live WorkshopSetting
row, ID 5 for tenant 1007. Its two selected enum IDs are valid and distinct.
Four earlier live rows differ from that effective row. No incoming foreign keys
reference the table, and the separate ItemPriceSetting table has no live rows.
The scope of any schema change is seven WorkshopSetting columns and the
filtered unique tenant index. Historical data reconciliation preserves the
effective row and the physical contents of earlier rows.

Discovery, contract freeze, detail/save, route integration and reconciliation
were applied. List/grid and domain-action phases did not apply to this settings
screen. No subagent delegation, full suite, application session, commit, push
or deployment was run. The shared workspace also contained edits from other
user-started Settings tasks.

## Reconciliation

The Workshop route loads the existing lazy child. The Settings shell owns
administrator access and the content viewport. The view uses the shared title,
form sections, controls, inline status, confirmation and primary action.
The job type options are local enum values. Workshop preferences are read
directly on entry or retry and saved in one request. A rejected save keeps the
draft. The save response does not trigger another read.

The existing single-row service, mapper and Settings endpoint authorization
own persistence. New subscriptions start with an empty type selection, false
switches and a zero margin. The source accepts a margin of 0–100 with at most
two decimal places. The screenshots show configured sample values.

The bilingual Administration guide topic links to `/Settings/workshopSetting`
and describes the save and retry flow. The settings field catalogue lists the
control and storage contract. The missing job types and operational consumers
are tracked in the evidence table above. Cost-center selection and its
application at posting remain open.

### Scoped checks

| Check | Result |
|---|---|
| Angular compilation | `ngc --noEmit -p ../.codex-build/smtp-frontend.app.json` exited successfully for Settings routes, vocabularies and guide content. |
| Angular tests | Three Workshop component tests passed under the scoped Karma configuration `../.codex-build/workshop-settings.spec.json`. They exercised the combined save, initial-load retry and retry with a retained draft. |
| Lint | ESLint exited successfully for the Workshop component, template, spec, model and service. |
| PrimeNG | MultiSelect, Checkbox and InputText metadata accepted the PrimeNG bindings. The margin input's native HTML attributes were checked by Angular compilation. |
| .NET compilation | The isolated `SiGma.ServerAPI` build produced the API and referenced Business, DataAccess, Helpers and ViewModels assemblies. A subsequent scoped DataAccess build produced the final migration SQL. |
| .NET test | One mapping round-trip test passed via `dotnet test .codex-build/workshop-mapping-verification/WorkshopMappingVerification.csproj --no-restore -p:UseSharedCompilation=false -m:1`. The harness compiled the repository's Workshop test against the built production assemblies. The initial shared test-project run hit a simultaneous compiler file lock. |
| .NET isolated rerun | All 109 filtered cases passed in `SiGma.BranchAccess.Tests` for `WorkshopSettingsTests` and `SettingsWorkspaceAdminEndpointTests`. Isolated direct runs also passed the Workshop mapping and Save administrator checks. |
| Experimental migration | Applied `20261124065051_CompleteWorkshopSettings` to `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`. The reviewed EF SQL, generated from the applied `20261124062032_AddVehicleExpenseSettings` baseline, adds seven Workshop columns and a filtered unique tenant index. The transaction superseded older live rows 1–4 for subscription 1007 by soft deletion and preserved all five rows. Independent readback confirmed the history ID, index, `decimal(18,2)` margin and unchanged original values on active row 5. |
| Migration boundaries | Record 5 retained its existing values. The seven new values have false/zero defaults. The pending Cost Centers and Payment Gateway entries remained pending, and the Workshop SQL contains no Broker operations. |
| Runtime | Application, responsive layout, RTL and theme acceptance remain pending. |

For owner acceptance, open Administration → Settings → Workshop as a tenant
administrator, save a test value and reopen the page to confirm it. Verify the
Arabic and English labels, narrow layout and Retry. Application timing remains
unmeasured.

Suggested commit messages:

- Angular `feat(settings): complete the Workshop settings tab`
- .NET `feat(settings): persist Workshop pricing and job preferences`
- Documentation `docs(settings): reconcile Workshop settings coverage`
