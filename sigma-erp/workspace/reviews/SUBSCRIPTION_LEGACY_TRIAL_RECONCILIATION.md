# Legacy Trial Request Inventory and Single Intake Reconciliation

Date: 2026-11-27
Target Database: `SQL5106.site4now.net / db_a82a9c_sigmaoperations1` (Sigma hosted development database)
Scope: CustomerMVC full retirement plan — Step 3 (`Legacy public trial intake`)

## 1. Hosted Database Inventory Results

Read-only inventory query against `db_a82a9c_sigmaoperations1`:

- Applied EF Core migrations in `__SigmaSubscriptionMigrationsHistory`:
  - `20261126090454_AddSandboxMonthlyRenewal`
  - `20261126143602_AddTrialReviewAndCompanyArchive`
- `Tenant` table: **3** rows total (Ids `1`, `2`, `3`)
  - All **3** rows have `Status = 4` (`Active`), `ArchivedAt = NULL`, `PublicTrialRequested = NULL`.
  - **0** rows have `Status = Pending`, `ArchivedAt IS NOT NULL`, or open `PublicTrialRequested` flags.
- `TenantOnboarding` table: **3** rows total
  - All **3** rows have `Status = Active`, linked to Tenants `1`–`3`, with non-null `IdentitySubscriptionId` and `ErpUserId`.
  - **0** pending or interrupted onboarding registrations exist.
- `Subscription` table: **3** rows total
  - All **3** rows have `Status = 4` (`Active`), matching the 3 active linked companies.

### Reconciliation Decision

- **Pending legacy MVC trial requests found**: `0`
- **Exceptions requiring operator review**: `0`
- **Existing companies & ERP accounts preserved**: All `3` active companies (`Id = 1, 2, 3`), their subdomains, subscriptions, `SiGma.Security` identities, and `SiGma.ServerAPI` ERP accounts remain untouched.

## 2. Single Public Trial Intake Path Enforcement

1. **MVC transitional intake (`SiGma.CustomerMVC`)**:
   - Replaced `ISubscriptionApiClient.RegisterTenantAsync` (`POST api/subscription/tenants/register`) with `SubmitTrialAsync` (`POST api/subscription/trials/submit`) in `SiGma.CustomerMVC/Services/ISubscriptionApiClient.cs` and `SubscriptionApiClient.cs`.
   - Updated `HomeController.StartTrial` to send only public trial intake fields (`PublicTrialInput` shape, omitting legacy `TaxNumber`/`RegistrationNumber`), handle HTTP `429 TooManyRequests` with `Cache-Control: no-store` while preserving entered fields, and render rejection messages without clearing user input.
   - Regression coverage added in `tests/SiGma.Platform.Tests/MvcTrialIntakeTests.cs`.
2. **Cutover / IIS edge (`SiGmaCustomerPortal/deploy/iis-config.cjs`)**:
   - Once traffic switches to `SiGmaCustomerPortal`, `POST /Home/StartTrial` and `POST /Home/SubmitQuote` return `303 SeeOther` to `/#create` and `/#quote`, and `/api/subscription/tenants/register` is absent from `portal-api-routes.cjs` (rejected with `404` by IIS `Reject unlisted service routes`), leaving `POST /api/subscription/trials/submit` from Angular `TrialFormComponent` as the sole live public intake path.
