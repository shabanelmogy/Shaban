# Agreement Documents settings

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Owner request | 2026-11-24, “راجع الشاشةوظبط المطلوب”, with AgreementDocuments.PNG |
| Shape | Tier M, UI screen 06 with an editable collection, backend pattern 4 |

| Evidence | Decision |
|---|---|
| Screenshot name, Required and Print with Invoice | Keep all three controls. A name is required after trimming and uses the existing 250-character add limit. Both flags default to false. TestDoc is example data. |
| Screenshot handles, Add Row, Remove and Save; Speed C0431 lines 3750–3762, 3883–3914 and 4379–4397 | Use the shared editable table and EditableRows with accessible Up/Down actions. Changes stay in the draft until Save. Previously the CDK event only moved controls, and Save issued parallel row CRUD requests with no order in the payload. |
| Sigma Settings route and authorization policy | Keep the current tab, admin access, navigation order, shared fixed footer and one content viewport. Use the shared discard guard and omit duplicate headings. |
| Persistence | Dedicated typed `GET/PUT AgreementDocument/Mine`, with one tenant-scoped read and one serialized transaction for the ordered row set. Existing IDs are immutable. Removed IDs must be explicit. Reject unknown or repeated IDs and incomplete snapshots before mutation. Retain the existing generic endpoints. |
| Historical links | Repository soft-delete remains the removal mechanism. Reject a requested removal when a rental or lease document row with an upload still links to that definition. Keep its ID and attachments intact. |
| Order | Save zero-based positions on AgreementDocument. Use the saved order in the settings and in the rental/lease document lists. Unordered definitions retain the consumers' alphabetical fallback. |
| Consumers | Required and Print with Invoice are stored flags. The captured settings code provides no contract for blocking agreement actions or assembling invoice output. Those workflows keep their current validation, private-file and financial rules. |

The 2026-10-27 Speed guide did not provide a dedicated settings-page explanation.
The 2026-10-28 Settings capture R0103/C0431 confirms ordered rows and one save.
The pinned Odoo comparison covers documents and signatures at a concept level.
Sigma's Charges settings supply the tracked ordered-row precedent. Unlike Charge
Settings, this feature must preserve existing identities and explicitly account
for removals because the rows are referenced from operational documents.

## Reconciliation

| Concern | Evidence |
|---|---|
| Angular and layout | UI1, UI3, UI10 and UI14. The existing lazy route and Settings layout retain one scroll viewport and fixed Save. EditableCollectionTable owns the row presentation and responsive labels. EditableRows owns confirmed removal and add focus. The move buttons keep keyboard focus available after reordering. The bilingual Administration guide is in `UserGuide/content/settings-topics.ts`. |
| API and access | UI22, UI26, UI28 and BE16. The tenant administrator route and endpoint rules cover GET/PUT Mine. The request carries editable fields, existing identities and an explicit removal list. A returned identity updates the same mounted controls after first save. A failed save keeps the draft. The settings read is direct. |
| Backend | The tracked settings service follows the Charges ordered-settings pattern and uses the existing SQL Server tenant lock. It validates the whole live ID set and attachment references, then saves once. Existing mapping profiles and generic DTO contracts remain valid. There is no financial calculation. |
| Queries | One read for definitions and one save with returned rows. The save checks linked uploads only when an explicit removal is requested. Existing definition FK indexes support those checks. Runtime query timing remains pending. |
| Migration | Applied `20261124061324_AddAgreementDocumentDisplayOrder` to verified experimental target `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`, from applied baseline `20261123185422_AddFormDocumentDisplayOrder`. The reviewed EF script added nullable int `AgreementDocument.DisplayOrder` and its migration history row in one guarded transaction. The eight existing definitions across two tenants remained present, all with unset positions. Unrelated pending migrations were kept outside this operation. |

## Verification

- The scoped Angular application compile passed under `ngc --noEmit -p ../.codex-build/smtp-frontend.app.json`. Both component specs passed under `ng test --watch=false --browsers=ChromeHeadless --ts-config ../.codex-build/agreement-document.spec.json --include=src/app/modules/Administration/Settings/components/agreement-document/agreement-document.component.spec.ts`. ESLint passed on nine touched files, and the PrimeNG Checkbox metadata check passed.
- The initial build compiled the changed backend projects and the API. A fresh dependency rebuild later hit duplicate properties in the unrelated Workshop settings view models. The isolated test build reused the compiled dependencies and excluded the unrelated Broker settings spec through a temporary MSBuild target. `dotnet vstest ../.codex-build/agreement-document-dotnet/SiGma.BranchAccess.Tests.dll /TestCaseFilter:"FullyQualifiedName~AgreementDocumentSettingsTests|DisplayName~AgreementDocumentController"` passed all five affected backend and authorization cases.
- Scoped source diffs and whitespace checks were reviewed across the Angular, .NET and documentation repositories. This coupled screen change used one agent.

Acceptance in the running application remains pending. Add two definitions,
change their order and flags, save, and reopen this tab and the linked rental
or lease document list. Test cancelling a removal and leaving a dirty draft.
Confirm that attempting to remove a definition with an existing upload retains
the settings and explains the failure. Check narrow widths and both languages.
No full suite, app automation, commit, push or deployment was run.

Suggested commits

- Angular `feat(settings): edit agreement document definitions in one draft`
- .NET `feat(settings): save ordered agreement document definitions atomically`
- Documentation `docs(settings): record Agreement Documents settings behavior`
