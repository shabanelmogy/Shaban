# Interrupted Registration Recovery and Dashboard Counts

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-27 |
| Basis | [CustomerMVC retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md) (Slice 2), [retirement review](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_FEATURE_REVIEW.md) |

## Decisions

1. **Authoritative Security lookup before contact correction**
   - `SiGma.Security` exposes `GET internal/tenants/{registrationId:guid}` (`ServiceKeyAuthorizationFilter`), returning `200 OK` with `TenantIdentityResultVM` (including `AdminUsername` and `AdminEmail`) when an `IdentityTenant` exists for `registrationId`, or `404 NotFound` when none exists.
   - `TenantIdentityService.RegisterAsync` returns explicit `Errors` codes (`"DuplicateUserName"`, `"DuplicateEmail"`) alongside `409` on username/email conflicts.

2. **Pre-link username/email correction (`PUT /api/portal/tenant-registrations/{registrationId:guid}/admin-contact`)**
   - Requires both `PlatformPortalPolicies.Create` (`platform-onboarding.create`) and `PlatformPortalPolicies.Resume` (`platform-onboarding.resume`).
   - Allowed only when `TenantOnboarding` exists, `Status != "Active"`, `Tenant.ArchivedAt == null`, lease is inactive (`LeaseUntilUtc == null || LeaseUntilUtc <= UtcNow`), no local identity/ERP link exists (`IdentitySubscriptionId`, `AdminUserId`, `SubscriptionCode`, `ErpUserId` all null/empty), and `SiGma.Security` authoritatively confirms `404 NotFound` for `registrationId`.
   - If Security returns `200 OK` (an identity already exists for `registrationId`), `SubscriptionAPI` reconciles and persists the link onto `TenantOnboarding`, rejects the contact change (`409`), logs `"TenantRegistrationIdentityReconciled"`, and preserves the existing identity and ERP account.
   - If Security times out or returns `5xx` (`!= 404`), `SubscriptionAPI` rejects the correction (`503`) so the request enters reconciliation with original values intact.
   - On authoritative `404`, `SubscriptionAPI` updates `AdminUsername`, `Tenant.AdminEmail`, and recomputes `RequestFingerprint` atomically in a serializable transaction, preserving `RegistrationId`, `TenantId`, `SubscriptionId`, `Subdomain`, `SubscriptionPlanId`, and company/contact fields, and writes `SubscriptionAuditLog` (`"TenantRegistrationContactCorrected"`) without credentials or raw connector payloads.

3. **Protected company profile during incomplete registration**
   - `PortalTenantDetail` exposes `HasIncompleteRegistration` (`TenantOnboardings.Any(Status != "Active")`).
   - `TenantService.UpdatePortalProfileAsync` runs inside `CatalogueWriteTransaction.RunAsync` (`IsolationLevel.Serializable` on relational providers) and rejects (`409`) changes to fingerprint-protected fields (`CompanyName`, `CommercialName`, `AdminFullName`, `AdminPhone`) while an incomplete registration exists, allowing `TaxNumber` and `RegistrationNumber` updates.
   - Angular `CompanyDetailsComponent` locks those four inputs when `hasIncompleteRegistration` is true, explains the lock, and links to `/admin/tenant-registrations/{registrationId}`.

4. **Dashboard company counts**
   - `SubscriptionReportService.OverviewAsync` and `DashboardAsync` exclude archived companies (`ArchivedAt == null`) so overview/dashboard company counts match the default `/admin/tenants` directory.

5. **Wizard guidance and field-level validation**
   - `RegistrationCreateComponent` renders per-field validation messages, moves focus to the first invalid control, surfaces saved failure messages and Security-linked lock state, and allows authorized operators to edit `adminUsername`/`adminEmail` when unlinked (`canCorrectContact`), calling `PUT .../admin-contact` before `POST .../resume`.
