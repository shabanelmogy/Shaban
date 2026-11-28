# Catalogue Archive and Registration Eligibility

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-27 |
| Basis | [CustomerMVC retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md) (Slice 1), [retirement review](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_FEATURE_REVIEW.md), [trial and archive freeze](SUBSCRIPTION_TRIAL_REVIEW_AND_COMPANY_ARCHIVE_CONTRACT_FREEZE.md), [ERP plan access freeze](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md) |

## Decisions and state matrix

1. **Catalogue archive guard (`ProductService.ArchiveAsync`)**
   - Execute inside `CatalogueWriteTransaction.RunAsync` (`IsolationLevel.Serializable` on relational providers, catching `DbUpdateConcurrencyException` with 409) using the injected `TimeProvider` (`TimeProvider.System` default).
   - Missing product returns 404. Already `ProductStatus.Archived` returns idempotent success.
   - Compute the UTC day boundary `nextUtcDay = clock.GetUtcNow().UtcDateTime.Date.AddDays(1)`.
   - Reject archiving (409) when any non-deleted plan of the product has:
     - A current `Active` term: `IsActive && Status == SubscriptionStatus.Active && EndDate >= nextUtcDay`.
     - A current `Trial` term: `IsActive && Status == SubscriptionStatus.Trial && (TrialEndDate ?? EndDate) >= nextUtcDay`.
     - A restorable `Suspended` term: `IsActive && Status == SubscriptionStatus.Suspended && EndDate >= nextUtcDay` whose latest `SubscriptionHistory` row with `ActionType == SubscriptionActionType.Suspended` (ordered by `ActionDate` desc, `Id` desc) has `OldValue == nameof(SubscriptionStatus.Active)`.
     - A pending provisioning reservation: a `TenantOnboarding` row with `Status != "Active"` whose `Tenant.ArchivedAt == null` and non-deleted `Subscription` is not `Cancelled` or `Expired` on a plan of the product.
   - Allow archiving when terms are `Cancelled`, `Expired`, past their UTC end date (`< nextUtcDay`), non-restorable `Suspended`, or linked only to completed (`"Active"`) onboarding whose term is terminal/ended.

2. **Registration and completion eligibility (`SubscriptionTerms`, `TenantRegistrationService`, `TenantRegistrationService.Reads`)**
   - `SubscriptionTerms.CanCompleteRegistration(plan, term, trialDays)` and `CanActivateReservedPlan(plan, term)` require the same catalogue state as `EligibleForDiscovery()`: non-deleted, `IsActive`, `IsPublic` on `SubscriptionPlan` and `ProductEdition`, plus non-deleted, `IsActive`, and `Status == ProductStatus.Published` on `Product`.
   - Trial completion (`trialDays.HasValue`) additionally requires `ProductType == ProductType.ERP`, `plan.TrialDays > 0`, `trialDays.Value > 0`, `plan.BillingPeriod == term`, and `Months(term) > 0`.
   - Direct non-trial completion (`!trialDays.HasValue`) additionally requires `HasNoCharges(BasePrice, YearlyPrice, SetupFee)`, `plan.BillingPeriod == term`, and `Months(term) > 0`.
   - `TenantRegistrationService.Reads.ReadStatusAsync` loads `ProductEdition` and `Product` for the reserved plan so `Recovery.CanResumeDirectly` matches completion eligibility.
   - `TenantRegistrationService.InitializeAsync` runs its eligibility read and reservation insert in a `Serializable` relational transaction so concurrent `ArchiveAsync` and reservation initialization serialize cleanly.
   - `TenantRegistrationService.RegisterCoreAsync` loads `ProductEdition` and `Product` with `reservedPlan` before external provisioning and re-checks `Tenant.ArchivedAt == null` and `SubscriptionTerms.CanCompleteRegistration(...)` inside the `Serializable` final local transition transaction before marking `TenantOnboarding` active. If ineligible at the final transition, the transaction does not commit `"Active"`, and `MarkFailedAsync` records `"Failed"` (409) without activating the tenant or subscription.

3. **ERP entitlement consistency (`ErpSubscriptionAccessReader`)**
   - Preserve existing UTC-day end semantics (`StartDate < nextUtcDay`, `Active && EndDate >= nextUtcDay`, `Trial && (TrialEndDate ?? EndDate) >= nextUtcDay`), `ProductType.ERP`, `ProductStatus.Published`, active plan/edition/product, and module-code mapping. Exclude archived companies (`ArchivedAt == null`) defensively.

## Transaction and scope boundary

- No schema or EF migration changes.
- No changes to trial duration calculation, renewals, commercial pricing, or entitlement module mapping.
- No Angular or deployment changes in Slice 1.
