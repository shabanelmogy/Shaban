# CustomerMVC full retirement implementation plan

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-27 |
| First implementation slice | Catalogue and trial eligibility consistency. Deployment and live acceptance have later gates. |

## Goal and architecture

Serve the public customer site and platform administration exclusively from `SiGmaCustomerPortal`. Keep `SiGma.SubscriptionAPI` as owner of platform data and workflows, `SiGma.Security` as owner of identity, and `SiGma.ServerAPI` as owner of ERP work and authorization. Retire the MVC deployment, then remove its source project and active dependencies. Maintain the agreed Arabic/English, RTL, light/dark and platform workflow contracts.

This plan uses the existing Angular 21 portal, ASP.NET Core and EF Core with SQL Server, and the existing IIS delivery model. It is based on the [retirement review](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_FEATURE_REVIEW.md), [trial and archive contract](SUBSCRIPTION_TRIAL_REVIEW_AND_COMPANY_ARCHIVE_CONTRACT_FREEZE.md) and [ERP entitlement contract](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md). Speed's host tenant list and captured route support preserving filters in the URL. The pinned Odoo rental index supplies no applicable retirement or provisioning rule. No new UI shape is needed. Reuse the existing step wizard, company directory, record details and shared controls.

The target for integration acceptance is the existing hosted Sigma development data. Use isolated databases and stub service dependencies for automated regressions. Preserve documented existing companies and ERP accounts. The agreed manual AED sandbox renewal remains separate from production collection. Actual billing, coupon redemption and effective domain routing are separate capabilities.

## Inventory, impact and disposition

| Surface and owning source | Current consumer and impact | Disposition |
| --- | --- | --- |
| Public portal and typed operator workflows. `SiGmaCustomerPortal/src/app/app.routes.ts`, module routes, `portal-api-routes.cjs` | Portal public plans, offers, trial intake and operator workspaces | Keep as the sole public/operator application. Extend the registration recovery experience and dashboard counts. |
| Registration and identity. `TenantRegistrationService.cs`, `TenantRegistrationService.Reads.cs`, `TenantIdentityService.cs`, portal Registration module | Company, subscription, Security and ERP identity writes are staged. Failed identity validation or profile edits can leave recovery unable to proceed. | Extend with safe correction before confirmed identity linkage, preserve the request and audit history, and protect recovery after uncertain remote outcomes. |
| Plan/product lifecycle and entitlement. `SubscriptionPlatformServices.cs`, `SubscriptionTerms.cs`, `ErpSubscriptionAccessReader.cs` | Catalogue archive currently protects only Active terms. ERP requires current eligible terms and a published ERP product. | Refactor eligibility guards. Verify trial, activation, suspension, expiry and module access together. |
| Public legacy trial intake. `HomeController.cs`, `SubscriptionApiClient.cs`, `TenantService.PortalRequests.cs` | MVC submits to the old endpoint. Portal pending-request listing uses the newer recorded-request marker. | Replace the old writer with the current portal intake. Inventory legacy rows and resolve one approved list of pending exceptions, if any. |
| Deployment and navigation. `deploy/iis-config.cjs`, ingress tests, old MVC controller paths | Saved URLs, public form traffic, CLI release build, IIS host, platform operators | Extend the canonical mapping and redirect rules. Assemble and identify repeatable release and rollback packages. |
| Source and tooling. `SiGma.Platform.slnf`, `SiGma.slnLaunch`, `SiGma.Platform.Tests.csproj`, publish profiles, startup/runbook docs | Build, developer startup, suites using MVC controllers, configuration and operating procedures | Replace the default workflow, move or supersede MVC-only behavior tests, and remove the MVC project and verified MVC-only dependencies after operational acceptance. |
| Shared backend routes. `SiGma.SubscriptionAPI/Controllers`, internal Security/ERP bridges | Established service-to-service and ERP flows. Some older endpoints may have consumers outside the portal. | Keep confirmed consumers. Close only externally reachable or obsolete routes shown to be MVC-only, after the consumer inventory. |

## Decisions and open evidence

| Question | Status | Working rule and closure |
| --- | --- | --- |
| Target and company disposition | Confirmed | Full MVC retirement. Company archive/restore and reviewed trial intake are already approved. |
| Correctable registration fields and operator permission | Decision for slice 2 | Proposed: operator with create and resume rights may correct validated username or email for the same saved request only after Security authoritatively confirms a conflict without a registration link. An ambiguous remote result enters reconciliation, and a confirmed link stays protected. Freeze the precise action, permissions and result codes before writing the correction. |
| Catalogue change versus existing term and reservation | Confirmed for first safe implementation | Freeze the archive/eligibility contract before edits. Protect current Active and Trial terms, restorable suspended terms, and pending provisioning reservations. Use exact UTC end-date semantics and consistent Product/Edition/Plan checks. |
| Continued use of saved links, host routes and service-only callers | Uncertain | Development and target owners supply published hosts, ingress rules, bookmarks and traffic/caller evidence. Confirm an actual redirect map and protected service route inventory before switch. |
| Old MVC pending requests | Uncertain | The earlier hosted counts establish no current legacy classification. Inventory candidates and links first. Existing linked subscriptions and ERP accounts are protected. Bring only separately confirmed actionable records into their approved disposition. |
| Cutover and stability window | Decision before switch | Proposed: a minimum of two business days covering a complete operating cycle, starting after the first successful target smoke check. Agree the actual host, cutover owner, rollback owner, schedule, and end condition during acceptance. Start engineering independently. |
| Production commercial operations | Confirmed scope | Finance registers and controlled AED sandbox testing are part of the accepted replacement. A future production settlement contract does not gate retiring the MVC application. |

An immediate switch would leave known state defects and no proven recovery path. Keeping both public form writers during transition would preserve conflicting behavior. Use a staged deployment with **one public trial writer**, a reversible routing change and a separate final code/service removal.

## Implementation and stage gates

### 1. Protect current terms and registration eligibility

**Owners and files**

`SigmaBackend/SiGma.SubscriptionAPI/Services/SubscriptionPlatformServices.cs`, `SubscriptionTerms.cs`, `TenantRegistrationService.cs`, `TenantRegistrationService.Reads.cs`, `ErpSubscriptionAccessReader.cs`, catalogue and registration tests in `tests/SiGma.Platform.Tests`.

- [ ] Freeze the server-side state matrix for archive, existing commercial terms and provisioning reservations. Check readiness before external provisioning and re-check the final local transition. Use the existing transaction and concurrency approach with compatible lock/query scope.
- [ ] Add failing regressions for an archive while a trial is current, an incompatible reserved plan during resume, and a concurrent archive while onboarding is in progress. Keep tests for valid terminal and safe archive cases.
- [ ] Implement matching rules without changing trial duration, renewals, commercial pricing or entitlement mapping.
- [ ] Gate: scoped SubscriptionAPI build and affected .NET tests pass. A supported current trial can continue its existing term, and an incompatible registration cannot report completed access.

### 2. Repair interrupted registration and align presentation

**Owners and files**

`TenantRegistrationService.cs`, `TenantRegistrationService.Reads.cs`, `PortalTenantRegistrationController.cs`, company-profile update in `SubscriptionPlatformServices.cs`, Security identity service if a typed definitive result is needed, `SiGmaCustomerPortal/src/app/modules/TenantRegistration`, and portal routing/guide/tests. Dashboard source: `SubscriptionReportService.cs`, portal Operations module.

- [ ] Trace the stored fingerprint and identity/ERP correlation on a definitive duplicate, a timeout after Security may have saved, and a profile edit during partial signup. Freeze the pre-link correction and protected-after-link rules.
- [ ] Add tests for duplicate email and username, correction with the original IDs, double submit, profile edits during onboarding, and safe retry after each confirmed or uncertain cross-service step.
- [ ] Implement server-authoritative recovery. Set the corrected fingerprint and required stored details consistently in the local write. Prevent changes to the protected fields while a registration uses them. Continue using the existing lease, immutable company/address and same registration ID. Record operator and action without credentials or sensitive raw connector payloads.
- [ ] Show precise edit/retry guidance and field-level validation in the wizard. Preserve the operator filters and existing pause/retry flow, and keep both vocabularies and the guide in sync.
- [ ] Match the dashboard company count to the default list by excluding archived companies, or provide a clearly labeled matching all-company drill-down if the operator requirement calls for the broader population. Test the displayed count and routed list together.
- [ ] Gate: affected backend and Angular tests demonstrate recovery and consistent company counts. Successful retry creates one company, one term, one correct identity and one ERP owner.

### 3. Reconcile open requests and make Angular the sole public intake

**Owners and files**

`TenantService.PortalRequests.cs`, legacy `SiGma.CustomerMVC/Controllers/HomeController.cs` and `Services/SubscriptionApiClient.cs` during the transition, SubscriptionAPI request lookup, migration history and hosted test data inventory.

- [ ] On the verified hosted development target, inventory pending and trial companies, registration provenance, terms, onboarding/identity linkage and archived state. Produce a redacted list of candidate IDs and counts. Distinguish completed, correctable, abandoned and materially unclear rows.
- [ ] Preflight reads and affected row counts. If the list has no outstanding legacy items, record zero and skip data writes. Otherwise, confirm the disposition row by row. Preserve the same company/address and existing linked identity or subscription where present. Use a bounded replay-safe repair for explicitly verified records. Keep a reconciliation report with before/after counts. Do not infer provenance solely from Pending or Trial status.
- [ ] Route legacy entry points to the new form or have the transition application use the same intake contract. Quiesce old write paths at switch. An open legacy tab must receive clear guidance to resubmit through the current site rather than silently writing to the retired flow.
- [ ] Gate: each known open request has a tested portal resolution or an agreed closure, there is one public writer, and the operator can reopen the original company without creating a duplicate. Existing Identity records and ERP account counts reconcile.

### 4. Make a release candidate and prepare target routing

**Owners and files**

`SiGmaCustomerPortal/deploy/iis-config.cjs`, `portal-api-routes.cjs`, `proxy.conf.spec.cjs`, `deploy/iis-config.spec.cjs`, portal and backend runbooks; target IIS/ARR, Security and ERP configuration.

- [ ] Record legacy host, URL paths and consumers seen in source or target logs. Start from these candidate document routes and confirm the published variants before encoding them.

| Legacy document URL | Destination in the new portal |
| --- | --- |
| `/Home`, `/Home/Index` and recognized public section bookmarks | `/`, `/#plans`, `/#quote` or `/#create` using an explicit mapping |
| `/Account/Login` | `/admin/login`; map only recognized local return destinations |
| `/Admin`, `/Admin/Index` | `/admin` with the existing permission-based landing |
| `/Admin/Resource?key=…` and published administration bookmarks | Explicit key-to-module map for companies, catalogue, inventory, subscriptions, quotes, usage, finance and audit. Test known and unknown keys. |
| `/TenantRegistration/Create` and accepted reference query | `/admin/tenants/new` or the matching registration tracker/resume destination using a validated reference |
| `/TenantRegistration/Result?registrationId=…`, `/TenantRegistration/Guide` | Protected `/admin/tenant-registrations/{id}` and `/admin/guide` |

The current registry maps the six catalogue keys (`products`, `product-editions`, `product-modules`, `product-features`, `plans`, `plan-features`) to `/admin/catalogue`. The `tenants` and `tenant-domains` keys map to `/admin/tenants` and `/admin/company-domains`. The `tenant-provisioning` key maps to `/admin/provisioning-steps`. The `invoices`, `payments` and `refunds` keys map to their `/admin/finance/{key}` tabs. The `usage` key maps to `/admin/usage-history`. The remaining keys map directly under `/admin`: `add-ons`, `coupons`, `subscriptions`, `quotes`, `usage-snapshots`, `usage-violations` and `audit`. Map a legacy edit bookmark to a specific record only when its identity and parent can be validated. Use the typed list fallback for other recognized records.

- [ ] Test case variants, sign-in and deep-link refresh, unknown destinations and legacy form POST handling. Keep redirect scopes to browser documents. Retain the existing typed API boundary.
- [ ] Produce a versioned Angular IIS package and matching SubscriptionAPI/Security/ERP artifacts, with configuration inventory and package fingerprint. The portal workspace currently lacks Git metadata, so record the exact source snapshot and lockfile used to build it. Retain the last accepted packages and ingress configuration for rollback.
- [ ] Verify the actual target configuration: HTTPS binding and trusted upstreams, ARR/rewrite and forwarding, the existing three-minute registration request budget, persistent Security key ring, target migration history and access, internal service connectivity, expiry worker and explicit Workshop mapping. Use target and account credentials through the established configuration sources.
- [ ] Gate: reproducible package, migration evidence, testable redirect map and rehearsed rollback on the acceptance target. Affected builds, targeted lint and proxy/IIS checks pass.

### 5. Accept the whole application on the hosted development target

**Owners and files**

Platform operator, ERP tester and target operator. Record package ID, cases, timestamp, expected and observed result in the cutover reconciliation.

- [ ] Verify public carousel, plans, comparison, quote and trial plus keyboard, mobile, Arabic/English and light/dark behavior. Verify protected sign-in, MFA when enabled, refresh, expiry, sign-out, restricted operator and cross-company boundaries.
- [ ] Execute public trial → same request review → activation → first login as tenant administrator → create ordinary ERP user → first login and Workshop verification. Confirm the trial date and lack of billing. Verify excluded modules or plan, an existing ERP session after suspension and an expired trial.
- [ ] Exercise a recoverable registration interruption, reversible archive, blocked archive for an active company, quote review and reconciliation, catalogue/inventory definitions, subscription actions, finance, recorded usage, dashboard and audit. Preserve the existing hosted company accounts and known pilot behavior.
- [ ] Reconcile the current route matrix against controllers and ingress. Use the 57 pattern / 67 method combinations from the prior review as baseline evidence and update it for deliberate changes. Verify positive flows and permission-denied flows against the shared contract. Test external legacy URLs and internal service reachability in their own channels.
- [ ] Gate: each cutover-critical journey has current target evidence from the same release candidate, with no unresolved P1 issue or missing owner decision. Authorize host routing separately from test acceptance.

### 6. Switch the public entry and monitor

- [ ] Capture the target baseline, expiry and registration queue counts, stable package IDs, previous ingress rules and agreed alerts. Drain or record in-flight submissions. Activate redirects and move public/operator traffic to Angular. Keep one working writer for public trial intake.
- [ ] Run a smoke check immediately: landing, login, persisted admin requests, ERP owner sign-in, Workshop access, and old document links. Monitor registration failures and interrupted requests, repeated upstream failures/timeouts, login and entitlement errors, and observed legacy traffic.
- [ ] Roll back if a critical path fails, duplicate/company identity mismatch is observed, isolation or entitlement is wrong, or agreed error thresholds are exceeded. Restore the last verified compatible ingress/release combination and stop new writes if necessary until one owner is clear. Keep additive schema and committed registrations. Never roll database data back over successful registrations, and never restore the retired legacy trial writer.
- [ ] Gate: the agreed operating window has passed, all smoke paths still pass, errors are within the agreed range, and no required consumer needs MVC.

### 7. Remove MVC from runtime and source

- [ ] Retire the old site/application pool and remove MVC from active publish jobs, host profiles and deployment procedures. Keep the agreed redirect entries in the new hosting layer.
- [ ] Remove `SiGma.CustomerMVC` from the standard solution/filter and launch profiles, the platform test project references and active tooling. Replace or retire the MVC-only quote, timeout, authentication and controller tests after identifying their Angular/API equivalents. Remove the source project through the normal reviewed version-control change.
- [ ] Retire MVC-only credentials/config entries and endpoints after confirming ownership. Preserve shared Security, SubscriptionAPI and ERP service credentials/routes and keep a recorded rollback artifact outside the active workflow for the agreed retention.
- [ ] Build and start the supported stack from a clean source snapshot with MVC absent. Run the targeted suites and final browser smoke when authorized. Confirm no active startup, build, deployment, documentation or traffic dependency. Historical references can remain for audit.
- [ ] Gate: Angular is the sole customer/admin frontend, MVC is absent from deployed and supported source/build workflows, redirects work, and customer records, ERP users and continuing commercial terms reconcile.

## Verification matrix

| Risk | Automated evidence | Hosted and operational evidence |
| --- | --- | --- |
| Wrong trial or lost ERP access | Catalogue/entitlement guards, reservation and lease tests, initial and resumed trial | Included Workshop user works, excluded/expired/suspended access follows the contract |
| Duplicate or stranded tenant | Profile, definitive duplicate, uncertain remote success and same-ID retry tests | Original company, one term and one linked ERP owner, plus ordinary user verification |
| Lost request or conflicting intake | Positive and replay tests for the new writer, migration/repair reconciliation checks as applicable | Each accepted legacy request accounted for, old public form only leads to the new path |
| Broken links, gateway or sessions | Proxy/IIS integration configuration tests, Angular routed specs and role tests | TLS, ARR timeouts, MFA/refresh, all old URL categories and current endpoint responses |
| Incomplete regression or removal | Scoped builds, affected `dotnet test`, `npm test -- --watch=false --include=…`, changed-file ESLint, `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs` | Release candidate browser matrix, approved switch log, rollback rehearsal and final clean stack without the MVC project |

For each implementation slice, use the applicable Sigma packets. Phase 00 records source/target evidence, Phase 01 freezes contracts, Phases 02 and 03 cover amended lists and forms, Phase 04 covers archive and recovery actions, Phase 05 covers ingress and deployment, and Phase 06 records result and owner sign-off. No application code, data or deployment was changed while drafting this plan. The eight Sigma packets passed their drift check.
