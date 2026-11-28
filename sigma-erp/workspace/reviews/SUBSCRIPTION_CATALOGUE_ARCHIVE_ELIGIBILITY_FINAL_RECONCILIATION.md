# Catalogue Archive and Registration Eligibility Reconciliation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-11-27 |
| Contract | [Catalogue archive and registration eligibility freeze](SUBSCRIPTION_CATALOGUE_ARCHIVE_ELIGIBILITY_CONTRACT_FREEZE.md) |
| Plan | [CustomerMVC retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md) (Slice 1) |

## Implemented behavior

| Area | Source and behavior |
| --- | --- |
| Product archive guard | `ProductService.ArchiveAsync` (`SiGma.SubscriptionAPI/Services/SubscriptionPlatformServices.cs`) runs inside `CatalogueWriteTransaction.RunAsync` (`IsolationLevel.Serializable` on relational providers), returns 404 when missing and idempotent success when already `ProductStatus.Archived`, and rejects archiving (409) when any non-deleted plan of the product has a current `Active` term (`EndDate >= nextUtcDay`), current `Trial` term (`(TrialEndDate ?? EndDate) >= nextUtcDay`), restorable `Suspended` term (`EndDate >= nextUtcDay` with latest `Suspended` history `OldValue == nameof(SubscriptionStatus.Active)`), or pending provisioning reservation (`TenantOnboarding` with `Status != "Active"`, non-archived tenant, non-deleted and non-terminal subscription). |
| Registration eligibility rules | `SubscriptionTerms.HasEligibleCatalogueState`, `CanActivateReservedPlan`, and `CanCompleteRegistration` (`SiGma.SubscriptionAPI/Services/SubscriptionTerms.cs`) align completion and resume eligibility with `EligibleForDiscovery()` (non-deleted, `IsActive`, `IsPublic` on plan and edition; non-deleted, `IsActive`, and `Status == ProductStatus.Published` on product), plus `ProductType.ERP` and positive `TrialDays` for trials or zero-charge terms for direct non-trial registration. |
| Onboarding readiness and final transition | `TenantRegistrationService.InitializeAsync` (`SiGma.SubscriptionAPI/Services/TenantRegistrationService.cs`) runs reservation initialization inside `IsolationLevel.Serializable` on relational providers. `RegisterCoreAsync` loads `ProductEdition` and `Product` with the reserved plan before external provisioning and re-checks `Tenant.ArchivedAt == null` and `SubscriptionTerms.CanCompleteRegistration` inside the `IsolationLevel.Serializable` final local transition transaction before setting `TenantOnboarding` to `"Active"`; if ineligible at the final transition, the transaction does not commit `"Active"` and `MarkFailedAsync` records `"Failed"` (409) without activating the tenant or subscription. |
| Status recovery and ERP access | `TenantRegistrationService.Reads.ReadStatusAsync` (`SiGma.SubscriptionAPI/Services/TenantRegistrationService.Reads.cs`) loads `ProductEdition` and `Product` for the reserved plan so `Recovery.CanResumeDirectly` matches completion eligibility. `ErpSubscriptionAccessReader.ReadAsync` (`SiGma.SubscriptionAPI/Services/ErpSubscriptionAccessReader.cs`) preserves existing UTC-day, published ERP product, and module-code rules and defensively requires `link.Tenant.ArchivedAt == null`. |

## Verification

- Scoped build: `dotnet build "F:/My Work/Sigma/SigmaBackend/SiGma.SubscriptionAPI/SiGma.SubscriptionAPI.csproj" --no-restore` — succeeded, 0 warnings, 0 errors.
- Scoped `.NET` tests: `dotnet test "F:/My Work/Sigma/SigmaBackend/tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj" --no-restore --filter "FullyQualifiedName~CatalogueArchiveEligibilityTests|FullyQualifiedName~CatalogueDraftTests|FullyQualifiedName~CatalogueFeatureTests|FullyQualifiedName~CatalogueStructureTests|FullyQualifiedName~RegistrationPlanEligibilityTests|FullyQualifiedName~PortalOnboardingQueueTests|FullyQualifiedName~PortalTenantRegistrationControllerTests|FullyQualifiedName~SubscriptionLifecycleTests|FullyQualifiedName~ErpSubscriptionAccessEndpointTests|FullyQualifiedName~CompanyDirectoryTests|FullyQualifiedName~PortalCompanyParityTests|FullyQualifiedName~QuoteWorkflowTests"` — 66 passed, 0 failed, 0 skipped.
- New regressions in `SiGma.Platform.Tests/CatalogueArchiveEligibilityTests.cs` cover: current trial archive block and UTC end-date release with `ErpSubscriptionAccessReader`, restorable vs. non-restorable/expired suspended and terminal cases, 8 incompatible catalogue combinations on `StatusPortalAsync` and `ResumeAsync` (zero external calls), archive rejection while onboarding is in progress, and final-transition rejection when the catalogue becomes ineligible before local completion.
- Updated fixture in `SiGma.Platform.Tests/PortalOnboardingQueueTests.cs` sets `Status = ProductStatus.Published` on the resumable direct-registration product fixture.
- Whitespace check: `git -c safe.directory="F:/My Work/Sigma/SigmaBackend" -C "F:/My Work/Sigma/SigmaBackend" diff --check` on changed files passed with exit code 0.
- Pending: SQL Server runtime verification on the hosted development database, Slices 2–7 of the retirement plan, full test suite, and deployment/cutover gates.

Suggested commit message for `SigmaBackend`: `fix(subscription): enforce catalogue archive and registration eligibility`
Suggested commit message for `sigma-erp`: `docs(subscription): freeze and reconcile catalogue archive eligibility`
