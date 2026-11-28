# National ID format settings

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | Yes |
| Request | 2026-11-24, “راجع الشاشة وظبط المطلوب”, with NationalFormat.png |
| Shape | Tier M, UI 06 tabbed settings workspace, BE16 Pattern 4 several rows keyed by country |

## Discovery and evidence

The Settings Layout Feature Review recorded a direct settings read for this tab. No feature-specific current state or frozen contract was found. The Speed 2026-10-27 guide and the individual customer explanation `b17e08451c95207b.txt` cover National ID documents with no dedicated format-settings guidance. The separate Speed 2026-10-28 Settings cycle, C0431 lines 3779–3794 and 4616–4748, supplies add/remove, country catalog, lowercase x and hyphen, and uniqueness by country. Contacts C0703 at 1395–1406 selects the format by country and document type 3. The pinned Odoo 19.0 Rental/Fleet source index and comparison matrix supply no equivalent settings rule. The screenshot provides fields and actions. Its Abu Dhabi value is example data.

| Item | Existing Sigma state | Decision |
|---|---|---|
| Country | Free-text cell; backend persists text and compares country/format pairs. | Use the existing tenant Country entity by numeric ID. Only active live countries are selectable; server applies the same predicate. Saved stale country references appear unselected for correction or removal. |
| Format | Free text, no frontend validation. | Both fields required. Format uses lowercase x (a digit position) and hyphen, with at least one x. This reviewer decision uses the screenshot hint and Speed character evidence, requiring a meaningful mask without imposing a country-specific length or hyphen placement. |
| Add/Remove/Save | Add and remove affect the form; AddList deletes missing country/format pairs and re-adds edited formats. | Shared EditableRows, confirmation for saved/touched rows, atomic key-based Save with explicit removed country IDs. A country change transfers the row to the new key. Replacing a draft with the same key updates that existing format. Omitted keys in the HTTP request remain, including unrelated concurrent edits. |
| Consumers | No Sigma customer-, driver- or document-write reader found. | This screen maintains formats. Applying masks to actual identity entry is outside the screen scope and requires the receiving document-country contract. |

## Contract and conformance

| Concern | Owner / reference | Contract |
|---|---|---|
| Route and shell | UI1/3/13; Link Accounts Details and shared Settings workspace | Keep /Settings/nationIDFormat, the admin tab, FeatureTitle, single content scroll owner and fixed Save. Guard dirty exit through the shared discard dialog. |
| Rows, controls and feedback | UI9/14/16/19/22/27; EditableCollectionTable, EditableRows, Select, FieldError, StateMessage and focusField | Searchable, labelled country select. Inline validation and retry; one progress owner; frozen controls during Save and confirmations. Keep mock data on the mask only, through the existing shared directive. |
| Reads | UI2/22 and BE16; VehicleExpenseSettings direct admin workspace projection | GET NationalIdFormatSettingModel/Mine returns Result<{ items, countries }>. Both are narrow, tenant-filtered projections. Options participate in this settings-specific eligibility policy and read directly with the settings draft; no independent cache. |
| Writes | BE8/16; ServiceHelper.UpsertByKeyAsync and UnitOfWork lock | PUT Mine accepts { items: [{ countryId, format }], removedCountryIds: number[] }. Client sends changed keys plus explicitly removed/replaced keys. Reject malformed, duplicate, overlapping or unavailable inputs before staging. One SaveChanges; missing removal keys are no-ops. Use same-country last-write semantics and tenant serialization. Replace the legacy generic routes and AddList; no remaining callers were found after the tab changes. |
| Access | UI26/BE9; SettingsWorkspaceAdminEndpointRules | Retain existing tenant-administrator access, including direct GET/PUT with the central endpoint rule. All data access scoped to the authenticated tenant. |
| Schema | BE1/2/8/16, Master1/7 | Existing table gains a Country FK and one live format per tenant/country. Archived original text remains in ArchivedCountry. Live rows must have a CountryId. No name fallback or default country. |

Experimental preflight verified SQL5106.site4now.net / db_a82a9c_sigmaoperations1, baseline 20261124065400_LinkBrokerSettingsToContactGroup, ten deleted rows and one live row. ID 7 of subscription 1007 had Country egypt and Format fffff, neither attributable to an eligible country and a valid mask. The owner explicitly approved archiving that row with its values preserved and applying the scoped migration. The migration guards the exact old active row on this target and requires separate resolution for any other unmapped live data.

## Source and database reconciliation

- The route retains the shared admin workspace, section title, a single scroll region, responsive collection, accessible country control and fixed Save action. The mask shows a bilingual format hint and visible validation. Save sends a delta and handles both a declared error and an HTTP error while retaining the draft. Removal and dirty-exit confirmation use the existing shared owners.
- The two typed endpoints are tenant-admin-only. The server reads two narrow projections, with no per-row query and no follow-up browser read after Save. It validates all changed country IDs in one query, narrows the upsert/removal queries to touched keys, and saves once. The unique filtered index supports tenant/key reads and protects concurrent first writes. The country index supports the restricted FK. Live timing remains pending.
- The new topic in the bilingual `UserGuide/content/settings-topics.ts` is available in Administration → Users and System → User Guide at `/UserGuide/admin-system`. It covers access, adding and editing, the mask grammar, duplicate restrictions, confirmed removal, Save and Retry.
- Migration `20261124092908_LinkNationalIdFormatsToCountries` was applied to the verified experimental target on 2026-11-24. The generated SQL changed only the national-ID settings table plus EF history. The neighboring migration was independently scoped, and the shared snapshot preserves its separate metadata. The archive and DDL ran in one SQL transaction. Exactly one row was archived, with its original country text and mask preserved. The transaction verified the original country and mask values on all eleven rows, zero remaining live rows, the filtered unique index, the check, the restricted trusted FK and the migration-history entry.
- Manual acceptance remains open for opening the page with an administrator, selecting a country and saving a valid mask, reopening the tab, checking duplicate and invalid masks, cancelling removal and dirty navigation, then checking keyboard, narrow layout, RTL and light/dark appearance. Applying these formats in customer document entry depends on a separate consumer contract.
- The root agent handled the bounded screen, API, migration and verification. No subagents, full test suite, application/browser workflow, deployment, or Git mutation were used. ChromeHeadless was used only by the targeted component-test runner.

## Verification

| Check | Result |
|---|---|
| Source | Scoped frontend, backend, migration and documentation diffs reviewed. Verified route, guide registration, both translations, endpoint authorization, designer/snapshot alignment and whitespace. Packet drift check passed. |
| Angular development build | `npm run ng -- build --configuration=development --output-path=../.codex-build/national-id-format` passed. |
| Angular scoped compile | `node --max-old-space-size=4096 node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p ../.codex/tsconfig.national-id-format-ui.json --noEmit` passed. |
| Angular component tests | `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=../.codex/tsconfig.national-id-format-spec.json --include=src/app/modules/Administration/Settings/components/nation-id-format/nation-idformat.component.spec.ts` passed 5 of 5. |
| PrimeNG | Select component metadata at `primeui://primeng/components/select.md` and final API-usage validation passed. |
| Frontend lint | The repository ESLint CLI passed for the nine changed HTML and TypeScript files. |
| .NET scoped build and tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj -m:2 -p:UseSharedCompilation=false --filter "FullyQualifiedName~NationalIdFormatSettingsTests\|FullyQualifiedName~SettingsWorkspaceAdminEndpointTests"` built the API and test projects with the isolated migration-designer target. It passed 114 of 114. The isolated SQL project separately compiled the final migration and its designer. |
| Experimental database | Post-commit read reported one migration-history entry, zero live formats, eleven preserved archived country texts and one matching approved archived row. |

Suggested commits

- Frontend — `Fix the National ID format settings editor`
- Backend — `Store National ID formats by tenant country`
- Documentation — `Record the National ID format settings contract`
