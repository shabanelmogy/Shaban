# Broker settings

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Owner request | 2026-11-24, “راجع التقرير وظبط المطلوب”, with Broker.PNG |
| Shape | Tier M, UI screen 06 tabbed settings workspace, backend pattern 4 single-row settings |

## Evidence and scope

The prior Settings Layout Feature Review confirms existing shared presentation for the Broker tab. No broker-specific current-state file or frozen contract was found. The screenshot establishes a Broker tab, one group selector, two independent checkboxes and Save. Its selected label, `Broker`, is sample tenant data. Other tabs belong to their own reviews.

| Item | Evidence and current Sigma behavior | Frozen decision |
|---|---|---|
| Group | Explicit screenshot field. Speed 2026-10-28 R0103/C0431:1771–1777 reads ContactGroup by customer type with an empty option, and line 1821 reads `brokerContactGroupId`. Sigma's hard-coded list yields enum ordinals, including sample names. | Use an optional number `brokerContactGroupId` backed by active, live customer contact groups in the current tenant. Display their names and permit clearing. Share the eligibility query among options, write validation and stale-selection normalization. |
| Driver name/details and hide rates | Explicit screenshot controls. Speed C0545:24–31 reads both flags and the group id in the agreement print controller. The capture has no additional references to those variables in that controller. Sigma's Broker settings have no operational reader. | Preserve the exact two Boolean preferences and false defaults for a new setting. Their effect on Sigma output is outside this tab and needs a consuming document, field and output contract. |
| Save and drafts | Explicit screenshot action. Sigma uses `BrokerSetting/Mine` but treats any emitted result as successful and issues another GET. Failed reads leave an editable default form. | Keep one typed PUT, handle both failure channels, block save before loading completes and during an in-flight save, retain failed drafts, and use the shared discard dialog when leaving with a dirty form. |

Speed's 2026-10-27 guide has no dedicated Broker settings chapter. Original explanation S005 describes broker integration generally and supplies no setting rules. The dated Settings capture and print initialization supply the evidence above. The pinned Odoo 19.0 Rental/Fleet source index and comparison matrix have no applicable broker settings rule.

## Contract and conformance

| Concern | Owner and reference | Contract |
|---|---|---|
| Layout and controls | UI1/3/13/16, Link Accounts Details and shared FormSection/Settings layout | Use the existing route `/Settings/brokerSetting`, title, content scroll owner, labelled select and checkboxes, and fixed shared Save footer. |
| Request lifecycle | UI2/22/26/28, existing Settings administrative session, loading and discard owners | Direct `GET BrokerSetting/Mine` and `GET BrokerSetting/MineOptions` in parallel under one initial loading operation. PUT `BrokerSetting/Mine` returns the standard Result. Use no settings cache or post-save GET. |
| Authorization | Master4 and UI26, Settings route guard, `SettingsWorkspaceAdminEndpointRules` | All three settings operations require the existing tenant administrator policy, with unassignable operation metadata. No separate Contact Groups permission, branch dimension or operational permission change. |
| Read and write | BE16 and `SingleRowSettingsService` / `IServiceHelper` | Persist optional `brokerContactGroupId` and the two Boolean flags in the tenant singleton. Missing settings start empty and false. An invalid or stale supplied ID is rejected on write. A saved association that later becomes unavailable reads unselected; the stored flags remain. Keep existing inherited route shapes and validate id-based updates too. |
| Mapping | BE3/4 and the Broker profile | Convention-map the scalar FK and flags. The reference object and retired ordinal are excluded from public contracts. |
| Schema | BE1/2/8/16 and Master1/7 | Add nullable FK to ContactGroup with restricted deletion and one live Settings row per tenant. Require a non-null deletion flag so every row visible to the singleton is covered by the filtered index. Preserve existing flags and original numeric values for evidence. Do not interpret an ordinal as a ContactGroup ID or auto-assign a group by name. |

The reviewed experimental target holds three live rows for subscription 1007. The existing singleton rule uses the latest row (ID 3), so scoped duplicate cleanup can soft-delete IDs 1 and 2 while retaining every stored preference and archived ordinal. No inbound foreign keys reference `BrokerSetting`. Existing groups have IDs 1, 4 and 9 and none is named Broker. The effective replacement group remains unset until an administrator chooses it.

The applied phases cover discovery, contract, detail/write, route integration and reconciliation. Grid/report and domain-action phases are inapplicable to this scalar settings editor. No accounting or calculation change is in scope.

## Source reconciliation

- The existing Broker route and Settings workspace render a single form with the three explicit controls, a labelled and clearable numeric selector, inline failures, Retry and one Save. The selector and checkboxes passed PrimeNG usage validation. The shared administrative session fences stale responses. The shared confirmation preserves dirty drafts unless the administrator confirms discard.
- The options, stale-read handling and save validation use the same tenant-scoped active customer-group predicate. The service retains the shared singleton read/upsert and serializes singleton writes using the existing entity/tenant lock. Its overrides own stale-selection normalization, save validation and inherited update validation. The new options operation follows the existing administrator-only boundary.
- The page sends two parallel initial requests for one singleton and a projected option list. A nonempty saved selection adds one existence read. A successful save avoids the previous follow-up GET. The data model adds the foreign-key index and the singleton's filtered unique tenant index. The verified experimental database has three eligible customer groups. Option-query timings and any need for a separate ContactGroup index remain pending.
- The English and Arabic Broker topic in `UserGuide/content/settings-topics.ts` is consumed by the Administration guide and its Users and System section. It covers prerequisite administrator access, selecting or clearing the group, the two saved preferences, Save and retry. Agreement print behavior remains pending.
- The owner can open Settings → Broker as a tenant administrator, check the available active customer groups, save a group and both switch values, revisit the tab, and confirm clearing the group and cancelling a dirty tab exit. Visual, keyboard, RTL and theme checks remain pending.

## Experimental migration

`20261124065400_LinkBrokerSettingsToContactGroup` was applied to
`SQL5106.site4now.net / db_a82a9c_sigmaoperations1`. The applied baseline
included `20261124062032_AddVehicleExpenseSettings`. The parallel Workshop
migration initially included the Broker model changes and was corrected
independently before the Broker migration. The Broker designer differs from the
preceding Workshop designer only in its identifier and Broker model metadata.

An isolated EF Core 10.0.13 build compiled the Broker migration and designer
and generated the SQL for this migration alone. The reviewed script altered
the archived ordinal to nullable, added the nullable foreign key, made the
deletion flag non-nullable with a false default and created the two indexes.
No other table was migrated. The SQL transaction verified the target, applied
baseline and exact three-row input before writing. The two superseded rows were
soft-deleted. Row 3 remained active with its two existing flags. The original
ordinals and flags remain intact on all three rows. All new group references
are empty. The migration history, filtered unique index and trusted foreign
key with restricted deletion were verified after commit. Rolling back the
schema does not reactivate the archived duplicates.

## Verification

The Broker settings implementation passed the scoped checks below. Owner
verification remains pending for the live screen. Agreement printing still
needs a separate output contract.

| Check | Result |
|---|---|
| Source | Reviewed Broker changes in the frontend, backend and documentation repositories. Scoped whitespace and conflict-marker checks passed after accounting for CRLF in shared files. The application guide is available through the Administration Users and System entry at `/UserGuide/admin-system`. |
| Angular development build | `npm run ng -- build --configuration=development --output-path=../.codex-build/broker-settings` passed with two build workers. The earlier application build was stopped during memory pressure. |
| Angular focused tests | `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=../.codex/tsconfig.broker-spec.json --include=src/app/modules/Administration/Settings/components/broker/broker.component.spec.ts` passed 3 of 3. The default test configuration compiles unrelated specs with pre-existing type errors. |
| Frontend lint | The repository ESLint CLI passed for 9 changed TypeScript and HTML files with no findings. |
| Backend focused build and tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter "FullyQualifiedName~BrokerSettingsTests\|FullyQualifiedName~SettingsWorkspaceAdminEndpointTests"` built the API and test targets and passed 110 of 110. The temporary MSBuild target excluded historical migration designers to reduce memory use and included this migration's designer and snapshot. |
| Pending | The visual screen, keyboard, RTL and theme checks, end-to-end save, and live read timing remain for owner acceptance. The test runner used isolated component tests with mocked HTTP. No application or end-to-end browser session, full-suite test or deployment was run. |

Suggested commits

- Frontend — `Fix broker settings contact-group selection and save feedback`
- Backend — `Link broker settings to tenant customer contact groups`
- Documentation — `Record broker settings contract and verification`
