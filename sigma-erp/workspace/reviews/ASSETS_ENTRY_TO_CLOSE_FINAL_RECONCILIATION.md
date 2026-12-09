# Assets entry to financial close reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-07 |

The [module review](ASSETS_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) identified the source defects and the [implementation contract](ASSETS_ENTRY_TO_CLOSE_CONTRACT_FREEZE.md) records the owner's delegation and the decisions used here.

## Reconciliation

| Finding | Implementation and evidence |
|---|---|
| A1 and A2, posting accounts | AssetService.AddAsync validates the selected type and saves the asset once. The type's expense and accumulated accounts remain posting leaves. The journal engine continues to use them directly. No generated child-account cleanup was needed for the verified sample, which contains no assets or installments. |
| A3, asset import | AssetProfiler maps the single capitalized cost into OriginalPrice, AssetCostPrice and TotalCost. Title identifies the row consistently in the import and duplicate check. The import requires an active type and writable branch, validates the valuation inputs and removes its unused account-name lookup. |
| A4, chronological coverage | A shared straight-line schedule calculates due installments. Monthly save checks the earlier posted installments of each selected asset inside its save transaction. Month and fiscal-year consistency checks detect missing or mismatched installments, and final close repeats the checks inside the existing serializable transaction. A zero scheduled installment needs no journal. |
| A5 and A6, financial reports | The common report query uses effective posted approved depreciation entries and the journal date. Summary, detail and annual reports share the same amount basis. Previous depreciation includes the opening amount. The annual screen selects a fiscal year with both dates and reuses the existing fiscal-year selector through the report grant. Legacy calendar-year readers retain their integer filter and the new posted amounts. The separate legacy monthly calculation uses the same schedule as preparation. |
| A7, historical accounts | AssetTypeService serializes account changes with depreciation and prevents remapping the type's accounts after a live installment. Equipment sale preparation uses the same schedule for prior and partial final installments. The equipment transfer workflow retains its own accounting and recorded history checks. |
| A8, input readiness | Asset create/edit and import reject invalid money relationships and unsupported methods when a balance remains to depreciate. The asset editor offers straight line. The batch also validates source inputs and role configuration. Branches with positive unsaved amounts require recording rights. |
| Shared UI | The fiscal-year filter adopts the project select and routed ReferenceLookupStatus. Summary and detail use that same loading owner. Their range inputs send both endpoints. The Assets guide explains imported cost, order of posting, posted reports and the close requirement in English and Arabic. |

## Scope and verification

- Discovery, domain and API contract, list and report reconciliation, write flow, posting and close actions, integration and final reconciliation were applied. Source changes are bounded to Assets, its import and closing handoffs, shared financial calculation use, translations, guide and affected tests. No screenshot round was supplied. Existing author changes in the close services and translation dictionaries were preserved.
- UI01 and UI02 still own type and asset entry. UI07 continues to own the four report screens and the posted report grids keep their existing row and total fields. The fiscal-year filter and options read are typed. The common accounting schedule and effective-entry query own the former formula duplication.
- View and reporting now read effective entries through a shared projected query. Create removes three account operations and commits. Edit retains the existing branch and history guard. Delete paths retain their dependency checks. The month/year checks add bounded coverage reads against current asset and existing installment indexes. SQL workload timings and plans remain pending.
- No EF migration is required. Read-only SQL on the previously verified hosted development target SQL5106 / db_a82a9c_sigmaoperations1, subscription 1007, returned one live type, zero active types with both account IDs, zero assets, zero installments and zero equipment transfers. No hosted data was changed.
- Angular development build passed with `ng build sigma --configuration development --progress=false`. The scoped `ng test sigma` run passed 21 cases in ChromeHeadless with a temporary project-local config extending the repository's spec config. The standard spec config also compiles unrelated existing fixtures, which still contain type errors. ESLint passed on 14 changed TypeScript and HTML files. PrimeNG validated the new select usage against its generated API metadata.
- API build passed with `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore --nologo -clp:ErrorsOnly`, with zero errors and warnings on the final build. The filtered `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore` run passed all 84 cases across AssetBranch, DepreciationSummaryAdapter, MonthCloseAdministrator, FiscalYearAdministrator and SalePreparation. The regression fixtures cover account leaves on create, the import basis, posted and voided entries across a split fiscal year, and closing before and after posting the due amount.
- Browser/application acceptance and SQL Server execution of the end-to-end financial flow remain pending. Use a populated test company to compare entry and import, monthly journal, all three reports, a skipped month, and month/year close. Test equipment transfer against the original posted accounts.
- No subagents were used. No commits or deployments were made.

Suggested messages

- Backend `fix(assets): reconcile depreciation posting and financial close`
- Frontend `fix(assets): show posted depreciation by fiscal period`
- Documentation `docs(assets): reconcile entry-to-close corrections`
