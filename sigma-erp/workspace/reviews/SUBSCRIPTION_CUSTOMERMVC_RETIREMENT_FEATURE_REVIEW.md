# CustomerMVC retirement readiness review

| Item | Value |
| --- | --- |
| Status | Blocked |
| Owner verification pending | yes |
| Review date | 2026-11-27 |

## Decision

Keep CustomerMVC available until the registration and product-lifecycle defects are resolved, outstanding MVC trial requests have a disposition, and the target is accepted through the actual customer-to-ERP path. The Angular replacement has source coverage for the agreed operating workflows. The previous isolated tests and hosted schema verification do not attest to the deployed application or the traffic switch.

## Findings

| Priority | Finding and effect | Source and closure |
| --- | --- | --- |
| P1 | An administrator username or email conflict can strand onboarding. The platform commits the company, draft term and request fingerprint before Security checks uniqueness. Recovery presents the saved username/email read-only and rejects a different fingerprint. A failed request also blocks company archive. In addition, the company profile endpoint accepts changes to company name, administrator name, trade name or phone while a registration is unfinished. Recovery reads those live fields and can then reject its own saved request as different. | `TenantRegistrationService.cs:67,94,121,359,446,459`, `TenantIdentityService.cs:75`, `registration-create.component.html:72,75,80`, `SubscriptionPlatformServices.cs:323`, `TenantService.PortalRequests.cs:52`. Add an explicit, state-checked correction or safe closure before a confirmed identity link. Keep the registration record and preserve idempotency after any external link. Guard profile edits that affect an unfinished fingerprint. |
| P1 | Product archive permits a product with a live trial when there are no Active subscriptions. ERP access requires a published product, so the trial can lose access before its agreed end when plan enforcement is enabled. The registration completion check also accepts a reserved trial plan without checking the product or edition state, so an interrupted request can complete against a now-ineligible catalogue. | `SubscriptionPlatformServices.cs:227`, `ErpSubscriptionAccessReader.cs:22,28`, `SubscriptionTerms.cs:26`, `TenantRegistrationService.cs:100`. Use matching current-term and in-flight reservation rules at catalogue and onboarding boundaries. Test a current trial, suspended restorable term, interrupted trial approval and a concurrent archive attempt. |
| P1 | MVC and Angular still submit public trials through different workflows. MVC calls the legacy request endpoint that can create a trial immediately, while Angular review requires the new request marker. Older MVC requests can reserve their address without appearing in Angular review. The current hosted inventory of such legacy requests and their disposition have not been verified in this review. | `HomeController.cs:63`, `SubscriptionApiClient.cs:44`, `SubscriptionPlatformServices.cs:278,367,416`. Inventory unresolved requests, resolve them deliberately and keep public form submission on one owner during cutover and rollback. |
| P2 | Default Companies excludes archived rows, but the dashboard totals and company status cards include them and link to the default list. Users can see counts with fewer link results. | `SubscriptionReportService.cs:20`, `SubscriptionPlatformServices.cs:278`, `operations-overview.component.ts:65,99`. Align the population or label the broader counts and provide a matching destination. |
| P2 | Old browser links have no mapped redirects in the inspected Angular or IIS routes. Moving the same hostname can send old account and registration bookmarks to the Angular 404 page. The dev launch profiles and platform tests still reference the MVC project. | `app.routes.ts:4`, `iis-config.cjs:45`, `SiGma.slnLaunch:18,42`, `SiGma.Platform.slnf:5`, `SiGma.Platform.Tests.csproj:22`. Map published URLs, test redirects, switch the standard launch profile, and update test/build references before removing the project. |
| P3 | The registration wizard reports a general validation error and marks invalid controls touched, but the inspected template does not identify individual invalid controls or move focus to the first one. | `registration-create.component.ts:190`, `registration-create.component.html:40`. Verify keyboard, RTL and mobile interaction on the target and add field-level feedback. [Web Interface Guidelines](https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md) |

## Functional and endpoint coverage

| Business surface | Source coverage and cutover evidence |
| --- | --- |
| Public landing, published plans, comparison, quote and trial intake | Matched. The trial flow is a deliberate replacement that routes requests for review. Legacy pending requests and public dual-write disposition remain open. |
| Platform login, two-factor input, role-based navigation, refresh and sign-out | Matched at source. Security resolves the current platform grants. Verify the target key ring, a real platform administrator, a restricted operator, and refresh and expiry in the target browser. |
| Company creation, administrator recovery, profile, archive and trial completion | Matched for the agreed replacement. Registration recovery and trial/campaign catalogue defects above block retirement. Archive replaces generic company deletion. |
| Catalogue and plan content, add-ons, coupons and domain records | Matched at source. Catalogue preserves draft boundaries. Inventory manages stored definitions. Actual coupon redemption, add-on billing and domain routing were not supplied by MVC. |
| Quote operations, subscriptions and ERP plan permissions | Matched within the agreed workflow. Quote onboarding follows the free direct activation path and does not settle an offer. The protected ERP read and resource-to-module mapping are independent of portal routing. Verify ordinary user and owner access, term/Workshop exclusion and existing-session behavior on the target. |
| Invoices, payments, refunds, audit, provisioning, usage and dashboard | Matched as recorded-data views or authorized maintenance. Sandbox manual AED renewal is enabled only under its development contract. Production settlement, automatic reminders, automated usage snapshots, failed-payment retry and hard quotas are outside the reviewed replacement. |

The shared ingress declares 57 anchored path patterns and 67 method combinations, including three public SubscriptionAPI patterns and one Security login pattern. Internal provisioning, ERP entitlement and legacy service endpoints remain backend surfaces. Versioned deployment must retain the same code/configuration the test evidence refers to. The current portal directory has no Git metadata. Capture a reproducible release identity and a matching rollback artifact.

## Cutover acceptance order

1. Fix the registration recovery and trial lifecycle defects. Reconcile legacy pending requests and designate one writer for public trial intake during migration. Record the deployed release, legacy URL map, rollback owner and reversibility/accounting boundaries.
2. Verify the target IIS HTTPS bindings and certificate trust, rewrite/ARR behavior, forwarding, three-minute registration timeout, Security key ring, internal Security and ERP connectivity, target database migration history, expiry worker and ERP entitlement mapping.
3. In the target browser, verify platform login with MFA if enabled, refresh and restricted roles. Submit a disposable public request, approve the same company, and sign into ERP as the linked administrator. Create an ordinary ERP user, verify the intended role and Workshop access, and verify an excluded plan or expired/suspended term. Exercise recovery and archive/restore as independent cases.
4. Verify the remaining operator workflows with representative development records, including quote acceptance and reconciliation, catalogue and stored inventory changes, subscriptions, finance and audit. Check portal deep links and the bilingual guide in Arabic and English, keyboard use and mobile layout.
5. Switch ingress and monitor real errors. Keep a deployable MVC rollback until the agreed acceptance window closes. Retire the MVC site and project only after verifying legacy link redirects, rollback and dependencies.

## Evidence boundary

Source-only by request. Examined MVC registry and controllers, Angular router and operator workspaces, ingress manifest and IIS generator, SubscriptionAPI onboarding/lifecycle/records, Security sessions and ERP plan-access integration. The local Speed guide and dated host-tenant route supplied URL filter context; the pinned Odoo rental index did not establish a rule for Sigma deployment, registration or archive. The eight Sigma recipe checks passed during this review. No application files were edited, no new build or product test was run, and no browser, database, live host, or deployment state was changed. The latest feature reconciliation records Angular 47, .NET 57 and ingress 23 passing checks and the hosted trial/archive migration verification on 2026-11-26. Those counts cover targeted suites, not the full application.
