| Item | Value |
|---|---|
| Status | Closed |
| Owner verification pending | yes |
| Request | 2026-11-24, “راجع الشاشة وظبط المطلوب”, with DDA.png |
| Shape | Tier M, UI type 06, backend pattern 4 tenant singleton |

## Scope and decisions

| Evidence | Frozen decision |
|---|---|
| DDA-1, screenshot, Direct Debit Authorization, Property, Mapping, Required | Use the existing Settings child and shared responsive mapping matrix. Keep the four fixed property identities, their editable mapping names and independent required flags. |
| DDA-1, rows `ddaNo`, `credit`, `date`, `description` | All four mapping values are text column headers. The Date mapping and Date Required flag bind to separate controls and transport properties. The screenshot and Sigma's existing text mapping fields support this correction. |
| DDA-1, values `DDANo`, `Credit`, `Date`, `Description` with the first flag selected | The reviewer used the displayed values as the initial form for a tenant without a saved row under the standing rule. All flags remain independently editable as in Sigma. Saved settings take precedence over the form defaults. |
| DDA-1, Save | Use GET and PUT `DirectDebitAuthorizationSetting/Mine` via BaseService. GET returns a tenant row or null. PUT persists all eight fields in one save and returns a command result. A rejected write retains the draft. A successful save needs no second GET. |
| Sigma source, `DirectDebitAuthorizationSetting.Date` | Store the text header under `Date`. Preserve recorded timestamps in a nullable archived column with no application reader. Use the confirmed default header `Date` for the new column in the verified experimental table. Preserve all other stored mappings and flags. |
| BE16 and verified experimental rows | Add a filtered unique index on the active tenant key. Keep the latest existing live row by ID, which is the current singleton read/write rule. Supersede older experimental duplicates by soft deletion and preserve their physical rows and mapping values. |
| Settings workspace access contract 169 | Keep the Admin Settings route and existing HTTP access policies. The tenant's subscription is resolved by the existing service/repository. No permission, accounting, import, or DDA transaction behavior is added. |

Speed 2026-10-27 guide §17 explains Settings and import evidence. The dated
2026-10-28 Settings sidebar, R0103 and C0431 show a dedicated DDA import-setting
load and save and a reference product field collection. C1423 uses its settings
in an operational import. The Sigma view and request support the four fixed
rows. No editable property list or operational importer is in this request.
The pinned Odoo SEPA payment documentation describes mandates and debit
collection and does not supply a file-header mapping contract for this view.

| Concern | Canonical owner and source target |
|---|---|
| Layout | UI1, approved Link Accounts settings and the Settings layout freeze. Keep shared `sigma-settings-page`, `sigma-settings-content`, DDA mapping rows, and footer. |
| Form and navigation | UI10/13/22/27/28. Use a typed reactive form, `FormSection`, shared primary action and state feedback, `freezeFormState`, and shared discard confirmation. Use a page loader per initial/retry GET and a button indicator per PUT. |
| Data and transport | UI2/BE16, `BaseService`, `SingleRowSettingsService`, `IServiceHelper`, and the existing mapper. Direct singleton read with no cache opt-in. No lookup, grid, export, numeric, or posting contract applies. |

## Source reconciliation

Discovery, contract freeze, detail/save, route integration and reconciliation
covered the fixed mapping form. Route navigation uses the shared confirmation
for an edited draft and waits for a dispatched Save. The routed load and retry
use the page loader. Save uses the shared primary action's busy state. Both
failure channels preserve the draft. The app-wide interceptor owns the success
message. The eight values use the existing property-name mapper on the tenant
singleton. The mapping lookup previously made one GET on entry and a second
GET after each Save. It now makes one direct GET on entry or explicit retry
and one PUT per Save. The filtered unique index supports the live tenant query.
Response timing and visual acceptance remain pending. The existing Settings
shell and the HTTP rules both resolve DDA access through the tenant
administrator policy. Grid and domain-action phases did not apply.

The Administration guide topic in `UserGuide/content/settings-topics.ts` covers
administrator access, the four column headers, Required, Save and Retry in
English and Arabic. The current Administration guide at
`/UserGuide/administration` includes it and links to
`/Settings/directDebitAuthorizationSetting`. The available workflow saves the
configuration. Sigma operational file-import consumption remains pending.

## Experimental migration

Applied `20261124092724_FixDdaImportDateMapping` on
`SQL5106.site4now.net / db_a82a9c_sigmaoperations1` from the verified applied
Broker baseline. The EF SQL covered only the DDA setting and its history row.
The same transaction verified the four expected rows, superseded older rows
1–3 for subscription 1007 by soft deletion, and retained ID 4 as active.
The four timestamps were preserved as `ArchivedDateValue`. Existing text
mappings and all four flags were compared before and after the migration.
The new text mapping was initialized to `Date`. A separate read afterward
confirmed the migration ID, both column types, deletion-flag nullability,
filtered unique index, four preserved timestamps and one active row.

## Verification

| Check | Command and result |
|---|---|
| Angular development build | `npm run ng -- build sigma --configuration development --source-map=false --output-path ../.codex-build/dda-frontend` succeeded and emitted the lazy DDA bundle. The initial build stopped on a National ID template type error. The concurrent National ID change resolved that issue before the successful build. |
| Angular compiler | `node ./node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p ../.codex-build/dda-backend/dda-ui.app.json` compiled the DDA component, guide and bilingual vocabulary sources. |
| Frontend regression tests | `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config ../.codex-build/dda-settings.spec.json --include=src/app/modules/Administration/Settings/components/dda/dda.component.spec.ts` passed 4 of 4 after reproducing four failures. |
| Backend build and tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter "FullyQualifiedName~DdaSettingsTests\|FullyQualifiedName~SettingsWorkspaceAdminEndpointTests"` built the API and test targets and passed 113 of 113. The isolated artifacts retained the DDA and Broker migration designers while excluding other historical designers. A separate focused regression run reproduced the old endpoint's JSON DateTime failure and passed after recompilation. |
| DataAccess build | The isolated build of `SiGma.DataAccess/SiGma.DataAccess.csproj` compiled the migration and its designer with zero warnings and errors. The DDA model block in the shared snapshot was reconciled with its designer after a concurrent snapshot update. |
| ESLint and component metadata | `node ./node_modules/eslint/bin/eslint.js` passed for the eight changed TypeScript/template files. The two PrimeNG usages passed metadata validation. [Checkbox](https://primeng.dev/checkbox) · [InputText](https://primeng.dev/inputtext) |
| Source diff | Checked the scoped Angular, backend and documentation changes. The DDA migration designer differs from the verified Broker baseline only in its migration identity and DDA model block. The shared form and settings owners cover this screen without a new reusable component. |

Owner verification covers opening the tab in both languages, checking narrow
layout and themes, saving a text header such as `Value Date` with the Date
Required flag on, reopening to confirm both values, and testing discard on
tab navigation. No full test suite, application session, commit, push,
deployment, or subagent was used.

## Suggested commits

- Frontend `fix(settings): correct DDA column mapping and save flow`
- Backend `fix(settings): persist DDA date mapping as text`
- Documentation `docs(settings): record DDA mapping contract and verification`
