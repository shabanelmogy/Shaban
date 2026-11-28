# Phase 5 Hosted Acceptance Execution Runbook (CustomerMVC Full Retirement)

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Date | 2026-11-27 |
| Governing plans & contracts | [Retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md), [Redirect contract](SUBSCRIPTION_PORTAL_MVC_REDIRECTS_CONTRACT_FREEZE.md), [Trial & archive contract](SUBSCRIPTION_TRIAL_REVIEW_AND_COMPANY_ARCHIVE_CONTRACT_FREEZE.md), [ERP entitlement contract](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md) |

> [!IMPORTANT]
> Execute this runbook ONLY after:
> 1. Generating the hosted `web.config` (`npm run build:iis` with hosted HTTPS `SIGMA_SUBSCRIPTION_API` and `SIGMA_SECURITY_API`).
> 2. Verifying hosted host settings in `SiGma.ServerAPI`, `SiGma.SubscriptionAPI`, `SiGma.Security`, and IIS/ARR.
> 3. Capturing the effective IIS site and bindings plus deployed packages, and identifying the compatible rollback package by checksum. Verify that any MVC package proposed for restoration uses the unified trial writer.
> 4. Receiving explicit owner authorization for Phase 5 execution on the hosted staging environment.

## 1. Release Candidate Identity Under Test

- **Target Host Portal URL**: `<pending-hosted-portal-https-origin>`
- **Target `SubscriptionAPI` HTTPS**: `<pending-hosted-subscription-api-https-origin>`
- **Target `Security` HTTPS**: `<pending-hosted-security-https-origin>`
- **Target `ServerAPI` HTTPS**: `<pending-hosted-server-api-https-origin>`
- **Local Release Provenance** (prior to hosted `web.config` regeneration):
  - [Current local candidate and package verification](SUBSCRIPTION_CUSTOMERMVC_RC_R3_FINAL_RECONCILIATION.md)
  - [Previous archived source and package evidence](SUBSCRIPTION_CUSTOMERMVC_RC_R2_FINAL_RECONCILIATION.md)
  - Initial portal manifest: `reviews/SUBSCRIPTION_PORTAL_LOCAL_RC_MANIFEST.tsv`
  - Initial backend publish manifest: `reviews/SUBSCRIPTION_BACKEND_LOCAL_RC_MANIFEST.tsv`
  - Hosted candidate manifest (to record before first test): `<file-hash-of-hosted-zip-or-manifest>`

## 2. Pre-Test Hosted Integrity Checks

- [ ] Existing active hosted companies (`db_a82a9c_sigmaoperations1` `Tenant` IDs `1`, `2`, `3`), active subscriptions, `SiGma.Security` identities, and `SiGma.ServerAPI` ERP accounts match pre-test baseline (`0` lost/mutated baseline links).
- [ ] Record the effective ASP.NET Core environment of SubscriptionAPI. Run the AED mutation case only on the approved hosted development sandbox with both environment `Development` and `SubscriptionPlatform:EnableSandboxRenewals=true`. On other targets, verify that the renewal UI is absent and that a signed-in operator with renewal permission receives 404 from the sandbox routes.
- [ ] Unresolved MVC public trial queue count confirmed (`0` expected per dated inventory, re-checked immediately before Phase 5).
- [ ] `ErpPlanAccess:Enabled = true`, `ResourceModules:Workshop = WORKSHOP`, `SubscriptionPlatform:EnableExpirySweep = true`, ARR upstream timeout `>= 180s`, `PortalIngress:TrustedProxyAddresses` matches ARR peer IP, `SecurityDataProtection` (if enabled) key ring & PFX accessible.

## 3. Acceptance Test Matrix (Record Expected vs. Observed per Case)

| # | Journey / Check | Expected Result | Observed Result | Pass/Fail | Evidence / Timestamp |
| --- | --- | --- | --- | --- | --- |
| 1 | Public landing page (`/`), carousel, language toggle (AR/EN + RTL/LTR), theme toggle (light/dark), keyboard and mobile layout | Page and carousel render, controls work by keyboard, and translations, direction and contrast remain correct | | | |
| 2 | Public trial request (`/`, `#create`) -> `POST /api/subscription/trials/submit` | Creates pending company request with `PublicTrialRequested = true`, NO immediate trial subscription, rate limiter enforces `429` + `no-store` beyond threshold | | | |
| 3 | Review same request in **Trial requests** (`/admin/trial-requests`) & activate ERP owner on existing company | Completes in `<= 180s` through ARR proxy, preserves same company & subdomain, creates `1` active/trial subscription, `1` Identity tenant/admin, `1` ERP owner, trial end matches plan `TrialDays`, zero billing/invoice recorded | | | |
| 4 | First sign-in of new Tenant Admin to ERP + create ordinary ERP user + first ordinary-user login -> access `Workshop` | Tenant Admin logs in using subscription code + email + password; creates ordinary ERP user cleanly; ordinary user logs in and accesses `Workshop` when included in plan | | | |
| 5 | ERP plan/lifecycle negative guards: excluded module/plan, existing ERP session after subscription suspension, expired trial | Workshop access denied cleanly for excluded plan/module, existing ERP session rejected on suspended/expired term | | | |
| 6 | Interrupted registration recovery & atomic contact correction | Duplicate email/username or remote timeout recovers on same `RegistrationId`; unlinked contact correction updates & completes cleanly; concurrent stale resume returns `409` reload guidance without creating duplicate Identity/ERP accounts; profile edit locks fingerprint fields until active | | | |
| 7 | Reversible company archive & blocked archive on active company | Active/pending company archive returns `409`; eligible company archives cleanly, disappears from default list & dashboard count, ERP access denied, restores cleanly | | | |
| 8 | Sandbox monthly AED renewal | On the approved `Development` sandbox with the flag enabled, an eligible test subscription supports AED preview, charge and confirmation. The term extends once and ERP access resumes. Ineligible terms reject renewal. When either prerequisite is absent, the UI action is hidden and the sandbox routes return 404 for an otherwise authorized operator. | | | |
| 9 | Restricted operator RBAC & authentication lifecycle | Sign-in, MFA (if enabled), refresh, sign-out, expiry/reauth preserve deep link; restricted roles (`OnboardingOperator`, `SalesOperator`, `CatalogueManager`, `SubscriptionManager`, `FinanceReader`) blocked (`403` / `/admin?access=denied`) outside granted screens | | | |
| 10 | Other admin workspaces on hosted data: Quotes, Catalogue, Coupons, Add-ons, Company Domains, Subscriptions, Finance (Invoices/Payments/Refunds), Usage History/Snapshots/Violations, Audit | Accurate data display, search/URL filter persistence, Arabic/English & mobile usability | | | |
| 11 | Legacy MVC URL redirects, direct deep loads & browser refresh | Approved document URLs, including mixed-case `/Admin`, `/Result/{guid}` and the 20 `/Admin/Resource` keys, return `302` on `GET` and `HEAD`. Approved legacy `POST` forms return `303`. Refreshing canonical `/admin` and its protected child routes renders the SPA without a redirect loop. | | | |
| 12 | API and ingress matrix | Reconcile the 58 anchored patterns and 68 method combinations from `portal-api-routes.cjs` with the deployed rules and controllers. Record positive requests and permission-denied responses for the same candidate. Unlisted and internal routes return `404` at public ingress. Verify internal service calls in their own channel, including `401` when service identity is missing. | | | |
| 13 | Rollback rehearsal on hosted acceptance target | Restoring compatible backup package + prior IIS `web.config`/bindings restores service cleanly while preserving additive migrations & committed tenants, leaving legacy trial writer blocked | | | |
| 14 | Public plans, plan comparison and quote submission | Published plans load at `#plans`. Two eligible published plans can be selected and compared using the public plan data. A valid quote submitted at `#quote` appears once in the operator quote queue. Record the fixture and quote reference. | | | |

## 4. Gated Phases 6 and 7 Checklist (Wait for Explicit Authorization Each)

### Phase 6 — Switch Traffic & Monitor
1. Pre-switch snapshot: capture queue/company/subscription baselines, stable hosted package ID + manifest hash, prior ingress rules & alert thresholds.
2. Drain/record in-flight MVC submissions, activate `SiGmaCustomerPortal` `web.config` redirects & switch site/DNS/IIS bindings to Angular.
3. Immediate smoke check (`/` landing, `/admin/login`, `/Result/{guid}`, `/Admin/Edit/...`, ERP owner login & Workshop entitlement) + verify only `POST /api/subscription/trials/submit` accepts public trials.
4. Monitor auth, onboarding interruptions, `409`/`5xx`/timeout metrics, and ERP entitlement logs over agreed window. Execute rollback plan immediately if any critical path fails or duplicate/wrong identity occurs.

### Phase 7 — Remove `SiGma.CustomerMVC`
1. Retire MVC IIS site/app pool and remove MVC from deployment/publish jobs. Keep all IIS redirect rules in `SiGmaCustomerPortal/deploy/iis-config.cjs`.
2. Remove `SiGma.CustomerMVC` from `SiGma.sln`, `SiGma.Platform.slnf`, `SiGma.slnLaunch`, and `SiGma.Platform.Tests.csproj` project references.
3. Migrate/retire MVC-specific tests (`MvcQuoteIntakeTests`, `MvcTrialIntakeTests`, `MvcRegistrationTimeoutTests`, `LegacyProvisioningRetryTests`, `MvcLegacyUrlGenerationTests`) to pure Portal/API/IIS equivalents as applicable and verify obsolete MVC-only endpoints/credentials cleanup.
4. Clean build and smoke run of remaining supported stack (`SiGma.SubscriptionAPI`, `SiGma.Security`, `SiGma.ServerAPI`, `SiGmaCustomerPortal`).
